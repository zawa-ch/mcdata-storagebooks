execute if data block ~ ~ ~ LootTable run title @s actionbar {"color":"red",translate:"container.spectatorCantOpen"}
execute if data block ~ ~ ~ LootTable run playsound minecraft:block.chest.locked block @s ~ ~ ~
execute if data block ~ ~ ~ LootTable run return fail
data modify storage storage_books:tmp/item_container container set from block ~ ~ ~ Items
data modify block ~ ~ ~ Items set value []
data modify block ~ ~ ~ Items set from entity @s SelectedItem.components."minecraft:custom_data"."storage_books:simple_container"
item modify entity @s weapon.mainhand [{function:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"storage_books:tmp/item_container"},ops:[{source:"container",target:"\"storage_books:simple_container\"",op: "replace"}]}]
data remove storage storage_books:tmp/item_container container
title @s actionbar {translate:"item.storage_books.simple_storage_book.swapped",fallback:"Storage Book とチェストの中身を入れ替えました"}
playsound minecraft:ui.button.click block @s ~ ~ ~
return 1
