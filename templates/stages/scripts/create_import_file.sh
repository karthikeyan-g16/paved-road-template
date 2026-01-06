#!/bin/bash

subscriptionId=$1
tfDecodedPlanPath=$2
importFilePath=$3

# extract resources that are planned to be created
tf_planned_res=$(jq '.resource_changes[] |
    select(.change.actions[] == "create"
		and (.type | startswith("azurerm_"))
		and .type != "azurerm_monitor_diagnostic_setting"
	    and .change.after.name) |
    {
        address: .address,
        type: .type,
        name: .change.after.name,
		rg:
		(
			if (.type == "azurerm_resource_group") then
                .change.after.name
            else
                .change.after.resource_group_name
            end
		),
        query:
        (
            if (.type == "azurerm_resource_group") then
                "az group show --name \(.change.after.name)"
            else
                "az resource list --name \(.change.after.name) --resource-group \(.change.after.resource_group_name)"
            end
        )
    }' $tfDecodedPlanPath)

# extract diagnostic settings that are planned to be created (all)
tf_planned_dxs=$(jq '.resource_changes[] |
	select(.change.actions[] == "create" and .type == "azurerm_monitor_diagnostic_setting") |
	{
		address: .address,
		name: .change.after.name
	}' $tfDecodedPlanPath)

# extract diagnostic settings that are planned to be created with a known target_resource_id
tf_planned_dxs_with_known_target=$(jq '.resource_changes[] |
	select(.change.actions[] == "create" and .type == "azurerm_monitor_diagnostic_setting" and .change.after.target_resource_id) |
	{
		address: .address,
		name: .change.after.name,
		parent_id: .change.after.target_resource_id
	}' $tfDecodedPlanPath)

echo "---------------Looking for existing resources on $subscriptionId---------------"

if [[ ! -z $tf_planned_res ]]; then
	# check if any of the planned resources already exisists in azure
	while read -r i; do
		address=$(jq '.address' <<<$i | xargs)
		type=$(jq '.type' <<<$i | xargs)
		name=$(jq '.name' <<<$i | xargs)
		query=$(jq '.query' <<<$i | xargs)
		rg=$(jq '.rg' <<<$i | xargs)

		if [[ ! -z $name ]] && [[ "$name" != "null" ]] && [[ ! -z $rg ]] && [[ "$rg" != "null" ]]; then
			echo "Looking for: $name ($address)..."
			echo "Query: $query"

			if [[ $type == "azurerm_resource_group" ]]; then
				az_response=$(eval "$query --query 'id'" | xargs)
			else
				az_response=$(eval "$query --query '[0].id'" | xargs)
			fi

			if [[ ! -z $az_response ]]; then
				echo "Found: $az_response"
				tf_planned_res=$(jq --arg addr "$address" --arg resp "$az_response" 'select(.address == $addr) += { id: $resp }' <<<$tf_planned_res)
			fi
			echo "--"
		fi

		unset address
		unset type
		unset name
		unset query
		unset rg
		unset az_response
	done <<<"$(jq -c <<<$tf_planned_res)"

	# check if any of the existing resources found have diagnostic settings and if so, check if they are also planned to be created
	while read -r i; do
		parent_type=$(jq '.type' <<<$i | xargs)
		parent_name=$(jq '.name' <<<$i | xargs)
		parent_id=$(jq '.id' <<<$i | xargs)
		query="az monitor diagnostic-settings list --resource $parent_id"

		if [[ ! -z $parent_name ]] && [[ "$parent_name" != "null" ]]; then
			if [[ $parent_type != "azurerm_resource_group" ]]; then
				echo "Looking for '$parent_name' diagnostics..."
				echo "Query: $query"

				az_response=$(eval $query)

				if [[ ! -z $az_response ]]; then
					while read -r j; do
						dx_name=$(jq '.name' <<<$j | xargs)
						dx_id=$(jq '.id' <<<$j | xargs)

						tf_planned_dxs=$(jq --arg name "$dx_name" --arg id "$parent_id" 'select(.name == $name) += { id: ($id + "|" + $name) }' <<<$tf_planned_dxs)

						unset dx_name
						unset dx_id
					done <<<"$(jq -c '.[]' <<<$az_response)"
				fi
				echo "--"
			fi
		fi

		unset parent_type
		unset parent_name
		unset parent_id
		unset query
		unset az_response
	done <<<"$(jq -c 'select(.id)' <<<$tf_planned_res)"
fi

if [[ ! -z $tf_planned_dxs_with_known_target ]]; then
	while read -r i; do
		name=$(jq '.name' <<<$i | xargs)
		parent_id=$(jq '.parent_id' <<<$i | xargs)
		query="az monitor diagnostic-settings list --resource $parent_id"

		echo "Looking for '$name'..."
		echo "Query: $query"
		az_response=$(eval $query)

		if [[ ! -z $az_response ]]; then
			while read -r j; do
				dx_name=$(jq '.name' <<<$j | xargs)
				dx_id=$(jq '.id' <<<$j | xargs)

				tf_planned_dxs=$(jq --arg name "$dx_name" --arg id "$parent_id" 'select(.name == $name) += { id: ($id + "|" + $name) }' <<<$tf_planned_dxs)

				unset dx_name
				unset dx_id
			done <<<"$(jq -c '.[]' <<<$az_response)"
		fi
		echo "--"

		unset name
		unset parent_id
		unset query
		unset az_response
	done <<<"$(jq -c <<<$tf_planned_dxs_with_known_target)"
fi

echo "-------------------------------Finished Looking--------------------------------"

existing_resource_list=$(jq 'select(.id) | del(.query, .type, .name)' <<<$tf_planned_res)
existing_diagnostics_list=$(jq 'select(.id) | del(.name)' <<<$tf_planned_dxs)

echo "Creating $importFilePath"

# if any of the resources or the diagnostics where found in azure, then we will import them
if [[ ! -z $existing_resource_list ]] || [[ ! -z $existing_diagnostics_list ]]; then
	printf "# auto imported resources and diagnostics from pipeline check\n" >"$importFilePath"

	# add existing resources to the import file
	if [[ ! -z $existing_resource_list ]]; then
		jq -c <<<$existing_resource_list | while read -r i; do
			printf "\nimport {\n" >>"$importFilePath"
			printf "  to = %s\n" "$(jq --raw-output '.address' <<<$i | xargs -0)" >>"$importFilePath"
			printf "  id = \"%s\"\n" "$(jq '.id' <<<$i | xargs)" >>"$importFilePath"
			printf "}\n" >>"$importFilePath"
		done
	else
		echo "No existing resources found!"
	fi

	# add existing diagnostic settings to the import file
	if [[ ! -z $existing_diagnostics_list ]]; then
		jq -c <<<$existing_diagnostics_list | while read -r i; do
			printf "\nimport {\n" >>"$importFilePath"
			printf "  to = %s\n" "$(jq --raw-output '.address' <<<$i | xargs -0)" >>"$importFilePath"
			printf "  id = \"%s\"\n" "$(jq '.id' <<<$i | xargs)" >>"$importFilePath"
			printf "}\n" >>"$importFilePath"
		done
	else
		echo "No existing diagnostics found!"
	fi
else
	printf "# nothing found to import\n" >"$importFilePath"
fi

cat "$importFilePath"
