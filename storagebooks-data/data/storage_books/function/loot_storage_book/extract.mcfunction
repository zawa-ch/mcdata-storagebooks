execute if function storage_books:is_chest_nonempty run \
	title @s actionbar {color:"red",translate:"item.storage_books.loot_storage_book.targetNotEmpty",fallback:"中身は空ではありません。"}
execute if function storage_books:is_chest_nonempty run return fail
execute unless data entity @s SelectedItem.components."minecraft:container_loot".loot_table \
	run tellraw @s {color:"red",translate:"item.storage_books.loot_storage_book.tableNotSet",fallback:"警告: ルートテーブルが設定されていません。"}
execute if data entity @s SelectedItem.components."minecraft:container_loot".loot_table \
	run data modify block ~ ~ ~ LootTable set from entity @s SelectedItem.components."minecraft:container_loot".loot_table
execute if data entity @s SelectedItem.components."minecraft:container_loot".seed \
	run data modify block ~ ~ ~ LootTableSeed set from entity @s SelectedItem.components."minecraft:container_loot".seed
item modify entity @s weapon.mainhand [{function:"minecraft:set_components",components:{"!minecraft:container_loot":{},"minecraft:enchantments":{"storage_books:simple_storage_book":1},"minecraft:max_stack_size":1,"minecraft:item_name":{"translate":"item.simple_storage_book.name","fallback":"Storage Book"},"minecraft:tool":{"rules":[],"can_destroy_blocks_in_creative":false},"minecraft:rarity":"uncommon","minecraft:tooltip_display":{"hidden_components":["minecraft:enchantments"]}}}]
playsound minecraft:block.enchantment_table.use block @s ~ ~ ~
return 1
