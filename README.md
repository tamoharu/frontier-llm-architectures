# 言語モデルはどう読むか、どう書くか。

Transformer の基礎から、Kimi、DeepSeek、Inkling、Muse など15機種の系譜、Mamba や拡散言語モデルの設計と実力までをたどる日本語の図解読本。2026年12月20日版。

|資料|GitHub で見る|PDF を保存する|
|---|---|---|
|本編　全100ページ|[図解読本](language-models.pdf)|[本編をダウンロード（約3 MB）](https://github.com/tamoharu/frontier-llm-architectures/raw/refs/heads/main/language-models.pdf)|
|別紙　A3 横1枚|[フロンティア言語モデルの系譜](family-map.pdf)|[系譜図をダウンロード（約193 KB）](https://github.com/tamoharu/frontier-llm-architectures/raw/refs/heads/main/family-map.pdf)|

保存した PDF を開くと、目次や機種索引から各章に移動できる。ブラウザで手短に読みたい方は、[長文処理の解説と比較実験](architecture.md)へ。

## どこから読むか

観測所の引き継ぎメモに「予備レンズは青い箱」「青い箱を棚 C04 に移した」と書かれている。間に千行の別の記録があっても、レンズの場所を答えられるだろうか。この例から、過去を探す仕組み、記憶を書き換える仕組み、答えを少しずつ直す仕組みの違いをたどる。

|知りたいこと|読本のページ|
|---|---|
|初めて読む。トークンや注意機構から知りたい|[2–17　観測所から Transformer まで](language-models.pdf#page=2)|
|モデルの成績と公開条件を見たい|[18–22　総合指数と比較の注意](language-models.pdf#page=18)|
|DeepSeek と Kimi を比較したい|[23–33　記録の圧縮、検索、状態の更新](language-models.pdf#page=23)|
|Inkling、Muse、ほかの各社の工夫を見たい|[34–50　層の反復、処理の分担、6機種の配置図](language-models.pdf#page=34)|
|Mamba や再帰型、計算中の学習を知りたい|[51–69　状態空間、畳み込み、TTT など](language-models.pdf#page=51)|
|拡散言語モデルの仕組みと実力を知りたい|[70–79　LLaDA、Dream、DiffusionGemma など](language-models.pdf#page=70)|
|系譜を通して見たい。用語・個別成績・原論文を引きたい|[80–84　年表と技術の合流](language-models.pdf#page=80) · [85–90　早見表と用語集](language-models.pdf#page=85) · [91–100　資料148件](language-models.pdf#page=91)|

本文の資料番号は巻末の書誌に、資料名は原文にリンクする。観測所の例は説明のための作例。性能は第三者評価または各開発元・研究者の報告値で、解釈には「私の見方」を付けた。

## 2026年12月20日の比較

Kimi、DeepSeek、Inkling、Muse を含む15機種を比較した。[Artificial Analysis（AA）の総合指数 v5.1](https://artificialanalysis.ai/articles/artificial-analysis-intelligence-index-v5-1)は、仕事や科学など9評価をまとめた指標で高いほど良い。**重み公開の首位は Kimi K3.1 Pro の43点。AA が利用条件の緩いライセンスに分類した中では、MIT の DeepSeek V4.1 Flash 1214 が38点で首位**。重み非公開では Kimi と同点で、長文の読み方が異なる MiniMax M4 に注目したい。

### 重みを入手できる系列と、版の照合が必要な機種

[Artificial Analysis の総合表](https://artificialanalysis.ai/leaderboards/models)を12月20日に参照し、[12月18日の Intelligence Index v5.1 公表記事](https://artificialanalysis.ai/articles/artificial-analysis-intelligence-index-v5-1)で先頭4件を照合した。総合指数は正答率を表すものではない。表は26点以上から重みの配布を確認した系列を抽出し、Inkling 2 Mini も併記。MiMo は配布版との対応が未確認。max は推論量の設定で、全機種の計算費用を揃えた比較ではない。

「公開」は重みを入手できるという意味。MIT・Apache 2.0 と独自条件を区別した。学習データや訓練コードまで含むオープンソース性は判定していない。規模は総数／トークンごとの有効数（十億パラメータ単位）。対象部位は各社の表記に従い、有効数は必要メモリを表さない。

|モデルと仕様出典|指数|重みのライセンス|規模|設計上の着眼点|
|---|---:|---|---|---|
|[Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)|43|独自・商用制限あり|2,800 / 104|再帰状態と過去の選択的な再参照|
|[DeepSeek V4.1 Flash 1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214) max|38|MIT|552 / 入力8・生成16 ※|入力処理と生成で役割を分離|
|[Mistral 5 Flash](https://huggingface.co/mistralai/NemoChonk-Flash-422B-A24B-Preview) max|37|独自|422.1 / 24.1|GDP が一語で3回更新。配布 Preview は92サブ層|
|[Amazon Ergo](https://huggingface.co/Amazon-FMR/Ergo)|35|独自|1,100 / 55|局所3層と全域1層。256専門家から8個を選び、共有1個も使用|
|[Mistral 5 Nano](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) max|33|独自|95.2 / 6.7|配布 Preview は72サブ層。両機とも512専門家から10個を選ぶ|
|[Tencent Hy4](https://huggingface.co/tencent/Hy4)|32|独自|770 / 49（言語部）|先頭1層は密、後続77層は MoE|
|[Ling 3.2 Flash](https://huggingface.co/inclusionAI/Ling-3.2-flash)|29|MIT|560 / 25|画像・動画も扱う MoE|
|[Inkling 2 Small](https://thinkingmachines.ai/model-card/inkling-2-small/)|28|Apache 2.0|594 / 17|局所・大域注意を併用|
|[MiMo-V2.6-Pro](https://artificialanalysis.ai/models/mimo-v2-6-pro)|27|版の対応は未確認|約1,000 / 42|[公開された RL 版](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-RL)は MIT|
|[GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash) max|26|MIT|320 / 18|疎な注意と線形注意、層間に mHC|
|[Inkling 2 Mini](https://thinkingmachines.ai/model-card/inkling-2-mini/)|19|Apache 2.0|26.4 / 延べ5.4|24層のうち中央12層を3周。有効数は1周なら3.4|

※ DeepSeek の規模は[初版の言語バックボーン](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash)の公表値。[技術報告](https://arxiv.org/abs/2609.19969)では短い語の並びを引く Engram に別途196 Bを使う。[1214 の設定](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214/blob/main/config.json)では40層・384専門家から6個選択を確認。1214 固有のパラメータ数は未確認。

### 重み非公開の比較対象

|モデル|同指数|公開資料から読める範囲|
|---|---:|---|
|[Meta Muse Wonder Full / Wonder](https://research.meta.ai/blog/muse-wonder) max|46 / 40|ベースモデルの強化と推論量を増やしたときの汎化を分析。注意層の配置や専門家数は同記事では不明|
|[MiniMax M4](https://www.minimax.io/blog/m4) max|43|全68層の疎な注意とキャッシュ管理を解説。[重みの分類](https://artificialanalysis.ai/models/minimax-m4)|
|[Step 5](https://www.stepfun.com/step-5/) |36|短い窓とブロック単位の参照を併用。[Preview の構成](https://platform.stepfun.ai/blog/inside-step-5-preview)の比率は製品版へ外挿しない|

同じ Meta の [Muse Spark Open](https://huggingface.co/meta-models/Muse-Spark-Open-816B-A42B) は重みが公開されている。総数816 B・有効42 B、言語部62層。調査時は総合表の指数が空欄のため、[読本の48–49ページ](language-models.pdf#page=48)で個別成績と公開範囲を比較した。

**用途で順位は変わる。** [同じ v5.1 の内訳](https://artificialanalysis.ai/articles/artificial-analysis-intelligence-index-v5-1)で、PDF 作業の全条件を満たした割合（GDP.pdf v1.1）は Kimi 50.6%、Muse Wonder Full 50.0%、Mistral 5 Flash 47.8%。一方、物理問題の FrontierPhysics では Kimi 5.0%、GPT-6.3 Astra max 35.2%。総合点だけで研究用途の優劣は決められない。独自の再評価は実施していない。

## 原稿と出典

[本編の原稿](book/main.typ) と [別紙の原稿](book/map.typ) を Typst で個別に組版した。図表と数式も原稿に含む。[出典台帳](book/sources.tsv) は参照キー、短い名前、URL、表題、掲載先・論文番号の順。行の順序が資料番号になる。

再出力には Typst 0.15 系と Noto Sans・Noto Sans CJK JP・Noto Serif CJK JP・DejaVu Sans を使用し、PDF 2.0 で保存する。本編の目次と相互参照は自動で組まれる。ページ構成や出典の順を変えたときは、別紙のページ番号と[巻末資料の区分](book/references.typ)も合わせる。

## 更新履歴

- 2026-12-20　初版公開。図解読本、系譜図、長文処理の解説、性能比較表、編集用の原稿、出典148件を収録。
