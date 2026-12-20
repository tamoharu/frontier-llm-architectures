# 言語モデルのアーキテクチャ

**長文処理・状態更新・拡散生成の比較**　｜　技術総説・改訂版　｜　2026年12月20日

Kimi、DeepSeek、Inkling、Muse など15機種の公開仕様と評価結果を整理し、Mamba や拡散言語モデルの比較実験を検討する。履歴の保存量、参照時の計算量、生成時の逐次処理を分けて分析する。

|資料|GitHub で見る|PDF を保存する|
|---|---|---|
|本編　全40ページ|[技術総説](language-models.pdf)|[本編をダウンロード（約1.5 MB）](https://github.com/tamoharu/frontier-llm-architectures/raw/refs/heads/main/language-models.pdf)|
|別紙　A3 横1枚|[フロンティア言語モデルの系譜](family-map.pdf)|[系譜図をダウンロード（約188 KB）](https://github.com/tamoharu/frontier-llm-architectures/raw/refs/heads/main/family-map.pdf)|

|章|主題|掲載内容|
|---|---|---|
|[1　基礎理論](language-models.pdf#page=3)|自己注意・KV キャッシュ・MoE|確率モデル、計算量、記憶容量|
|[2　比較対象](language-models.pdf#page=7)|15機種の総合評価と6機種の層配置|規模、重みの配布条件、広域参照の頻度|
|[3–4　DeepSeek・Kimi](language-models.pdf#page=9)|圧縮・索引・状態更新|MLA、DSA、CED、KDA の比較|
|[5–6　各系列の設計](language-models.pdf#page=12)|層間伝達・計算深度・長文処理|GLM、Ling、Inkling、Mistral、Ergo、MiMo、Hy4、Step、MiniMax、Muse|
|[7　状態空間モデル](language-models.pdf#page=19)|状態遷移と注意の併用|Mamba、Jamba、Falcon、Nemotron|
|[8　記憶と計算](language-models.pdf#page=22)|再帰・畳み込み・推論時学習・検索・量子化|xLSTM、RWKV、Hyena、BLT、TTT、Titans、RETRO、BitNet|
|[9　拡散言語モデル](language-models.pdf#page=26)|復元順序と生成の並列度|LLaDA、Dream、DiffusionGemma、Mercury、GLaD|
|[10　考察](language-models.pdf#page=30)|実験結果の適用範囲|機構別の利点と評価上の限界|
|[参考文献](language-models.pdf#page=31)|148件|原論文、モデルカード、配布設定、第三者評価|

PDF の機種名は本文各節に、資料番号は参考文献にリンクする。[長文処理と対照実験の要約](architecture.md) はブラウザ上でも閲覧できる。

## 評価方法

製品の比較には [Artificial Analysis Intelligence Index v5.1](https://artificialanalysis.ai/articles/artificial-analysis-intelligence-index-v5-1) を使用した。[総合表](https://artificialanalysis.ai/leaderboards/models)の参照日は2026年12月20日。研究モデルは各論文内の対照群と比較した。性能値は公表値で、独自の追試は行っていない。

## 原稿と出典

[本編の原稿](book/main.typ) と [別紙の原稿](book/map.typ) を Typst で個別に組版した。図表と数式も原稿に含む。[出典台帳](book/sources.tsv) は参照キー、短い名前、URL、表題、掲載先・論文番号の順。行の順序が資料番号になる。

再出力には Typst 0.15 系と Noto Sans・Noto Sans CJK JP・Noto Serif CJK JP・DejaVu Sans を使用し、PDF 2.0 で保存する。本編の目次と相互参照は自動で組まれる。ページ構成や出典の順を変えたときは、別紙のページ番号と[巻末資料の区分](book/references.typ)も合わせる。

## 更新履歴

- 2026-12-20　改訂版。設計、実験条件、結果を主題別に集約し、本文と参考文献を全40ページに再構成。別紙の参照先を更新。

- 2026-12-20　初版公開。図解読本、系譜図、長文処理の解説、性能比較表、編集用の原稿、出典148件を収録。
