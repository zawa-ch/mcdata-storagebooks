execute if function storage_books:is_chest_nonempty \
	run title @s actionbar {color:"red",translate:"item.storage_books.stacking_storage_book.targetNotEmpty",fallback:"チェストは空ではありません。"}
execute if function storage_books:is_chest_nonempty run return fail
execute unless function storage_books:stacking_storage_book/is_nonempty \
	run title @s actionbar {color:"red",translate:"item.storage_books.stacking_storage_book.empty",fallback:"この本には何も入っていないようです。"}
execute unless function storage_books:stacking_storage_book/is_nonempty run return fail

data modify storage storage_books:tmp/stack_container containers set from entity @s SelectedItem.components."minecraft:custom_data"."storage_books:container_stack"
data modify block ~ ~ ~ Items set from storage storage_books:tmp/stack_container containers[0]
data remove storage storage_books:tmp/stack_container containers[0]
item modify entity @s weapon.mainhand [{function:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"storage_books:tmp/stack_container"},ops:[{source:"containers",target:"\"storage_books:container_stack\"",op: "replace"}]}]
data remove storage storage_books:tmp/stack_container containers
playsound minecraft:block.dispenser.dispense block @s ~ ~ ~
return 1
