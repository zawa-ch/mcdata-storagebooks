# Queueing Storage Book

先入れ先出しで、チェスト16個の内容を持つことができる本。

## 入手

### クラフトから

(不定形クラフト)  
[本と羽根ペン](https://ja.minecraft.wiki/w/%E6%9C%AC%E3%81%A8%E7%BE%BD%E6%A0%B9%E3%83%9A%E3%83%B3) + [ラピスラズリ](https://ja.minecraft.wiki/w/%E3%83%A9%E3%83%94%E3%82%B9%E3%83%A9%E3%82%BA%E3%83%AA) + [エンダーチェスト](https://ja.minecraft.wiki/w/%E3%82%A8%E3%83%B3%E3%83%80%E3%83%BC%E3%83%81%E3%82%A7%E3%82%B9%E3%83%88) + [レッドストーントーチ](https://ja.minecraft.wiki/w/%E3%83%AC%E3%83%83%E3%83%89%E3%82%B9%E3%83%88%E3%83%BC%E3%83%B3%E3%83%88%E3%83%BC%E3%83%81)

### 関数

関数 `storage_books:give_queueing_storage_book` を用いることで、その関数の実行エンティティに Queueing Storage Book を与えることができる。

```mcfunction
function storage_books:give_queueing_storage_book
```

## 用途

### 収納として

以下のブロックを[叩く](https://ja.minecraft.wiki/w/%E6%8E%A1%E6%8E%98)ことで、ブロック内のインベントリを本の内部インベントリに追加する。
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

同様に、中身が空である各チェストに対して、スニークしながら叩くことで、本の内部インベントリに最初に追加したものから順にブロック内のインベントリに移動する。

いずれのチェストも、シングルチェスト(ブロック状態`type`=`single`のもの)のみ有効。
