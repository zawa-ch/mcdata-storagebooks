# Loot Storage Book

チェストのルートテーブルを持つことができる本。

## 入手

### 関数

マクロ関数 `storage_books:give_loot_storage_book` を用いることで、その関数の実行エンティティに Loot Storage Book を与えることができる。

マクロ変数として、次の引数を与える必要がある。
- `loot_table`  
	適用する[ルートテーブル](https://ja.minecraft.wiki/w/%E3%83%AB%E3%83%BC%E3%83%88%E3%83%86%E3%83%BC%E3%83%96%E3%83%AB)の[リソース位置](https://ja.minecraft.wiki/w/%E3%83%AA%E3%82%BD%E3%83%BC%E3%82%B9%E4%BD%8D%E7%BD%AE)。  
	e.g. `minecraft:chests/spawn_bonus_chest`

```mcfunction
function storage_books:give_loot_storage_book {loot_table:"<ルートテーブル>"}
```

## 用途

以下のブロックを[叩く](https://ja.minecraft.wiki/w/%E6%8E%A1%E6%8E%98)ことで、チェストを本が持っているルートテーブルのチェストに変換する。
- [チェスト `minecraft:chest`](https://ja.minecraft.wiki/w/%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [銅のチェスト `minecraft:copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [風化した銅のチェスト `minecraft:exposed_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [錆びた銅のチェスト `minecraft:weathered_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [酸化した銅のチェスト `minecraft:oxidized_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [錆止めされた銅のチェスト `minecraft:waxed_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [錆止めされた風化した銅のチェスト `minecraft:waxed_exposed_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [錆止めされた錆びた銅のチェスト `minecraft:waxed_weathered_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [錆止めされた酸化した銅のチェスト `minecraft:waxed_oxidized_copper_chest`](https://ja.minecraft.wiki/w/%E9%8A%85%E3%81%AE%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)
- [トラップチェスト `minecraft:trapped_chest`](https://ja.minecraft.wiki/w/%E3%83%88%E3%83%A9%E3%83%83%E3%83%97%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88)

いずれのチェストも、中身が空のシングルチェスト(ブロック状態`type`=`single`のもの)のみ有効。
