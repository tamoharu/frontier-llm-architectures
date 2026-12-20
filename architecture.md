# 長い履歴をどこに残し、どう読み返すか

[図解読本](language-models.pdf) · [系譜図](family-map.pdf) · [比較表](README.md) · 2026-12-20

Kimi と DeepSeek はともに、トークンごとに一部の専門家だけを使う MoE を採用する。これは主に各トークンの変換を担当する部分の工夫だ。両者の違いは、過去のどの情報を次のトークンに渡すかを決める注意機構に現れる。

[別紙の系譜図](family-map.pdf)では対象の15機種を横断して追える。下図の矢印は設計の変遷を示す。系列をまたぐ同名の技術は共通点を示し、重みの継承を意味しない。

```text
DeepSeek  V2 (MLA + MoE) → V3.2 (DSA) → V4 (CSA + HCA) → V4.1 Flash (CED + CSA2)
Kimi      K2 Thinking (MLA) ──┐
          Kimi Linear (KDA) ──┴→ K3 (KDA + Gated MLA) → K3.1 Pro (KDA + Gated DSA)
```

## DeepSeek は履歴の表現、検索、入力処理を順に変えた

1. [V2](https://arxiv.org/abs/2405.04434) の MLA は、過去の各位置のキーと値を低次元の潜在表現にまとめて保存する。1位置あたりの保存量は減るが、位置数は入力とともに増える。
2. [V3.2](https://arxiv.org/abs/2512.02556) の DSA は軽量な索引で関連する位置を選び、精密な注意計算をそこに集中させる。保存量と毎回読み出す量は別の問題だ。
3. [V4](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro) は、圧縮した履歴からさらに参照先を選ぶ CSA と、より強く圧縮して広く参照する HCA を組み合わせた。
4. [V4.1 Flash](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) は因果エンコーダ20層とデコーダ20層に分けた。デコーダが広い範囲を参照するためのキーと値をエンコーダの最終出力から作る。大量の入力を先に処理する段階では有効パラメータが生成時の半分になる。CSA2 は層ごとに索引や計算結果の再利用方法も変える。

## Kimi は状態に要約する層と、過去を直接引く層を組み合わせた

[K2 Thinking](https://huggingface.co/moonshotai/Kimi-K2-Thinking) は MLA を採用。[Kimi Linear](https://arxiv.org/abs/2510.26692) が導入した Kimi Delta Attention（KDA）は、入力に応じて何を忘れ、何を書き込むかを調節しながら、固定サイズの行列を更新する。長さに比例して履歴を保存する必要がなくなるのは、この種類の層に限られる。

[K3](https://huggingface.co/moonshotai/Kimi-K3) は KDA と広域参照用の Gated MLA を併用し、層間の情報伝達にも Attention Residuals を採用した。[K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro) は93層のうち69層が KDA、24層が Gated DSA。広域参照の側に DeepSeek 系の選択機構を取り入れた。大規模な強化学習も同時に行っており、総合点の差から注意機構単独の効果は分離できない。

## 同じ長文でも異なる設計を選べる

例えば長い作業ログの末尾で、冒頭の識別子を正確に答える場合を考える。状態に要約する層では識別子が後の更新で失われないか、索引を使う層では元の位置が検索に残るかが問題になる。これは仕組みから予想される失敗要因で、各モデルの実測結果ではない。

- [Inkling 2 Small](https://thinkingmachines.ai/model-card/inkling-2-small/) は48層のデコーダで近傍を見る層と広域を見る層を使う。専門家は384個から8個を選ぶ。局所注意は直近の位置を残すため、遠い過去も状態に書き込める KDA とは保持の仕方が違う。
- [MiniMax M4](https://www.minimax.io/blog/m4) は全68層で MSA2 を使い、参照する範囲をブロック単位で選ぶ。MFlashKV は履歴の大部分を SSD に置き、必要になるブロックを先読みする。検索の精度に加え、転送を計算中に終えられるかも性能を左右する。
- [Muse Wonder](https://research.meta.ai/blog/muse-wonder) は未知の課題への汎化を比較する資料として有用。公開記事の範囲では、どのように履歴を保持するかをこの図に配置する根拠は足りない。

## 層の配置図から分かること

[読本50ページ](language-models.pdf#page=50)では、公開された設定から、入力に近い順に1層を1目盛りとして描いた。大きく分けると次の2種類がある。

- [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro/blob/main/config.json) と [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash/blob/main/config.json) は、広い範囲から候補を選ぶ層がそれぞれ93層中24層、45層中11層。間に状態を更新する層がある。
- [Ergo](https://huggingface.co/Amazon-FMR/Ergo/blob/main/config.json) と [Inkling 2 Small](https://huggingface.co/thinkingmachines/Inkling-2-Small/blob/main/config.json)、[Mini](https://huggingface.co/thinkingmachines/Inkling-2-Mini/blob/main/config.json)、[MiMo-V2.6-Pro-RL](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-RL/blob/main/config.json) は、近くの窓の間に広域の参照を挟む。順に64層中16層、48層中8層、24層中4層、70層中10層が広域。Mini は固有の層だけを数えた。[中央12層の反復](https://thinkingmachines.ai/model-card/inkling-2-mini/)を含むと48回通過する。

Kimi と Ergo はどちらもおおむね4層に1回広域を読む。間の3層で過去を要約し直すか、直近の位置に戻って読むかが違う。広域を読む頻度だけで検索精度や必要メモリを比較するのは難しい。

## 新しい設計のどこが効いたか

総合指数に載っていない方式の実力を知るには、何を比べればよいだろうか。ここでは、同じ論文の中で設計や設定を変えた実験を集めた。数値は各行の出典の報告値。同じ行の差を読むための表で、行間では課題や条件が違う。[全方式の早見表](language-models.pdf#page=86)には速度や容量の例も載せた。

|問いと出典|動かした条件|何が変わったか|
|---|---|---|
|[Kimi Linear・表1](https://arxiv.org/abs/2510.26692)　状態更新の層は多いほどよいか|16層、同じ演算予算で KDA 対 MLA の層数比を変更|次の語を予測する検証 PPL は小さいほどよい。0対1 で5.77、3対1 で5.65、15対1 で5.82|
|[Mamba 系の対照実験・表7](https://arxiv.org/abs/2406.07887)　注意を一部残すとどうか|8 B規模で同じ3.5 Tトークン。混合型は注意が約7％、ほかに状態更新と位置ごとの変換を使う|多分野の選択問題 MMLU に5例を添えた正答率は Mamba-2 が48.70％、Transformer が50.07％、混合型が53.60％|
|[Huginn・表1](https://arxiv.org/abs/2502.05171)　同じ処理を何回繰り返すか|3.5 Bで同じ重みの反復回数を変更|文脈に合う続きが選べるかを測る HellaSwag で4周43.46点、16周64.67点、32周65.21点。高いほどよい|
|[LLaDA 2.1・表1](https://arxiv.org/abs/2602.08676)　確定したトークンを直せると何が変わるか|Flash の2.0と2.1速度優先を比較|複数課題の平均点は72.43から72.34。一度の処理で生成した平均トークン数は3.08から5.93に増えた。両方とも高いほどよい|
|[DiffusionGemma のモデルカード](https://ai.google.dev/gemma/docs/diffusiongemma/model_card)　拡散版と自己回帰版の実力差はどれくらいか|同系列の26B A4B。学習や生成の条件も異なる|科学の選択問題 GPQA Diamond の正答率は拡散版73.2％、Gemma 4 は82.3％。並列に予測できても正答率が上がるとは限らない|

**私の見方。** 読み方を学ぶには「なぜ状態と検索を併用するか」が良い入口になる。Kimi Linear と Mamba 系の比較は、両者を組み合わせる動機を具体化してくれた。ただし混合型では位置ごとの変換も変わる。注意だけの効果や、どの機種にも使える最適比率までは特定できない。

書き方を学ぶには、一度の計算でどれだけ確定できるかに注目したい。LLaDA 2.1 の速度優先では一度に進む量は約1.93倍だが、実際の所要時間には一回の計算の重さと入力や道具を待つ時間が加わる。[本編の最後](language-models.pdf#page=83)では、質問や記録を置く場所を変えて何を測れるかを提案している。観測所を使った試験は未実施。
