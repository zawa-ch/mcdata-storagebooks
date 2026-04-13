execute if data block ~ ~ ~ LootTable run title @s actionbar {"color":"red",translate:"container.spectatorCantOpen"}
execute if data block ~ ~ ~ LootTable run playsound minecraft:block.chest.locked block @s ~ ~ ~
execute if data block ~ ~ ~ LootTable run return fail
execute unless function storage_books:is_chest_nonempty run return fail
execute if function storage_books:queueing_storage_book/is_full \
	run title @s actionbar {color:"red",translate:"item.storage_books.queueing_storage_book.empty",fallback:"この本はもういっぱいです。"}
execute if function storage_books:queueing_storage_book/is_full \
	run return fail

data modify storage storage_books:tmp/queue_container containers set value []
execute if function storage_books:queueing_storage_book/is_nonempty \
	run data modify storage storage_books:tmp/queue_container containers set from entity @s SelectedItem.components."minecraft:custom_data"."storage_books:container_queue"
data modify storage storage_books:tmp/queue_container containers append from block ~ ~ ~ Items
data modify block ~ ~ ~ Items set value []
item modify entity @s weapon.mainhand [{function:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"storage_books:tmp/queue_container"},ops:[{source:"containers",target:"\"storage_books:container_queue\"",op: "replace"}]}]
data remove storage storage_books:tmp/queue_container containers
playsound minecraft:block.dispenser.dispense block @s ~ ~ ~
return 1
