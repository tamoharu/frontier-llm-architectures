#import "design.typ": *
#let loc(id) = link(label(id))[#txt([p.#pg(id)],color:sea,sz:9.0pt,bold:true)]
#let key(id,name) = link(label(id))[#txt(name,sz:9.3pt,bold:true,color:sea)]
#leaf("index",[早見表　　01　／　製品の系列],[機種名から、設計の出発点を引く],"aa aav",main:true,accent:sky)[
  #small[機種名と右端のページから本文へ移動できる。数字は AA 総合指数 v5.1。各社の製品の順と、先行技術のつながりを示す。重みを引き継いだ例は #jump("transfer",[別の図]) に分けた。]
  #dat((1.23fr,0.38fr,1.65fr,0.4fr),
    [掲載機種],[指数],[世代・技術のつながり],[本文],
    key("ergo",[Amazon Ergo]),[35],[局所の窓と GQA → 広域だけ位置の扱いを変える],loc("ergo"),
    key("csa",[DeepSeek V4.1 Flash 1214]),[38],[V2 → V3.2 → V4 → V4.1 の読み書きの分業 → 1214],loc("deepseek"),
    key("glm",[GLM-5.3-Flash]),[26],[GLM-5 の DSA → 線形注意と4本の残差経路を併用],loc("glm"),
    key("hy",[Tencent Hy4]),[32],[Hy3 Preview → 本体の索引を後段や下書き役と共有],loc("hy"),
    key("ink",[Inkling 2 Small]),[28],[Inkling-Small → 局所5層と広域1層の組],loc("ink"),
    key("mini",[Inkling 2 Mini]),[19],[同じ第2世代で中盤の12層を3回使う小型機],loc("mini"),
    key("k31",[Kimi K3.1 Pro]),[43],[K2 と Kimi Linear → K3 → 広域の参照先を選ぶ K3.1],loc("kimi"),
    key("ling",[Ling 3.2 Flash]),[29],[3.1 Flash 1019 → KDA と MLA の構成を保って更新],loc("ling"),
    key("mimo",[MiMo-V2.6-Pro]),[27],[V2-Flash → V2.5 → V2.6。構造は公開 Pro-RL で確認],loc("mimo"),
    key("minimax",[MiniMax M4]),[43],[Text-01 → M3 → M4 で二層先の記録を取り寄せる],loc("minimax"),
    key("mistral",[Mistral 5 Flash]),[37],[Mistral 7B、Mixtral の後に共同事前学習の第5世代],loc("mistral"),
    key("shortcut",[Mistral 5 Nano]),[33],[Flash と同じ専門家数で、幅と段数を抑えた機種],loc("shortcut"),
    key("wonder",[Muse Wonder]),[40],[Spark 1.3 と比較。会話をまたぐ記憶を公表],loc("wonder"),
    key("wonder",[Muse Wonder Full]),[46],[汎化を分析。公開された別機種は #key("spark",[Spark Open])],loc("wonder"),
    key("step",[Step 5]),[36],[3.5 Flash → 5 Preview → 5。短い窓と塊の選択を併用],loc("step"))
  #small[設定と公開範囲は #jump("openrank",[重みの配布と版]) 、#jump("closedrank",[重み非公開の比較]) へ。内部構造の根拠は個別ページの資料に示した。]
]

#leaf("indexstate",[早見表　　02　／　記憶と計算],[読み方を変えた試みの成績を引く],"",accent:sky)[
  #small[各行は別の実験。名前を押すと、学習量・比較相手・出典があるページに戻る。↑ は高いほど、↓ は低いほど良い。正答率・合格率は％、PPL は次の語の予測指標。]

  #dat((1.28fr,1.18fr,1.6fr),
    [モデル・本文],[工夫],[同じ実験での比較],
    jump("mamba",[Mamba]),[選択的に更新],[6課題平均 ↑　2.8 B で63.3％、Pythia 同規模で59.1％],
    jump("mamba2",[Mamba-2]),[状態の更新を行列計算にする],[Pile PPL ↓　2.7 B で6.09、初代2.8 B で6.22],
    jump("mamba3",[Mamba-3]),[回転と複数入出力],[7課題平均 ↑　MIMO 57.6％、同規模の Mamba-2 55.7％],
    jump("mammix",[Mamba-2 混合]),[注意を約7％残す],[MMLU 5例 ↑　53.60％、状態中心の構成48.70％],
    jump("hybrid",[Jamba]),[7対1で注意を挟む],[256 K の KV 容量 ↓　4 GB、Mixtral 32 GB],
    jump("hybrid",[Nemotron 3 Super]),[専門家の入力を圧縮],[MMLU-Pro ↑　83.73％、Qwen3.5-122B-A10B 86.70％],
    jump("falcon",[Falcon-H1 7B]),[注意と状態を並列に],[MMLU ↑　77.38％、Qwen3 8B 76.63％],
    jump("xlstm",[xLSTM]),[ゲートと行列の記憶],[検証 PPL ↓　mLSTM 8.89、Mamba 9.14],
    jump("rwkv",[RWKV-7]),[消去と書き込みを分ける],[LAMBADA ↑　73.4％、Qwen2.5 3B 67.1％],
    jump("hyena",[Hyena]),[長い畳み込み],[Pile PPL ↓　2次で9.2、GPT 9.1。演算は約18％減],
    jump("hyena",[LFM2.5]),[短い畳み込みと注意],[MMLU-Pro ↑　44.35％、Qwen3 1.7B 42.91％],
    jump("ttt",[TTT]),[小さな学習器を更新],[Pile PPL ↓　更新を細かくして14.05から12.35へ],
    jump("needles",[Titans]),[驚きで記憶を更新],[16 K の単一検索 PK ↑　MAC 98.4％、TTT 88.4％],
    jump("e2e",[TTT-E2E]),[本体の一部を更新],[128 K 入力処理の速度 ↑　全域注意の2.7倍])
  #detail([読み違えないために])[Jamba の容量は重みを含まない。TTT-E2E は回答を生成する時間を含まない。Titans は問題の形式が変わると数字も変わる。]
]

#leaf("indexwrite",[早見表　　03　／　入力、推敲、生成],[書き方や計算の単位を変えた試みを引く],"",accent:sky)[
  #small[↑ は高いほど、↓ は低いほど良い。同じ行の比較にも、教材や利用できる情報が異なる場合がある。個別ページにその違いを記した。]

  #dat((1.35fr,1.18fr,1.68fr),
    [モデル・本文],[工夫],[同じ実験での比較],
    jump("blt",[BLT]),[バイトの区切りを選ぶ],[7課題平均 ↑　予測の難しさで区切ると61.1、空白では58.0],
    jump("bit",[BitNet 2B4T]),[三値の重み],[CPU で1語片 ↓　29 ms、Qwen2.5 1.5B 65 ms],
    jump("retro",[RETRO]),[別の資料を検索],[質問応答の完全一致率 ↑　45.5％、資料なしの対照30.4％],
    jump("huginn",[Huginn]),[同じ層を反復],[HellaSwag ↑　4周43.46点、32周65.21点],
    jump("llada",[LLaDA 8B]),[全文の空欄を復元],[漢詩の逆向き復元 ↑　45.6％、Qwen2.5 7B 38.0％],
    jump("dream",[Dream 7B]),[Qwen2.5 を転用],[GSM8K 8例 ↑　77.2％、転用元78.9％],
    jump("bd",[Block Diffusion]),[塊ごとに確定],[LM1B PPL の上限 ↓　4位置で28.23、16位置で30.60],
    jump("llada2",[LLaDA 2.1]),[確定した語を修正],[Flash の TPF ↑　速度優先5.93、2.0 では3.08],
    jump("curriculum",[DreamReasoner]),[短い塊から学ぶ],[最終版の AIME 2025 ↑　4位置で65.0％、32位置で63.3％],
    jump("gemma",[DiffusionGemma]),[入力の計算を再利用],[GPQA Diamond ↑　73.2％、Gemma 4 同系列82.3％],
    jump("mercury",[Mercury 3]),[商用の拡散生成],[実サイト50件の操作 ↑　完了25件、開発元の環境],
    jump("glad",[GLaD]),[推論の途中を拡散で作る],[科学の長い推論の部分集合 ↑　39.39％、自己回帰21.57％])

  #sub[数字が大きくても、意味は同じとは限らない]
  #small[TPF は一度の処理で進めたトークン数。毎秒何個進めたかを知るには一度の処理時間も要る。さらに、正しい回答を一件得る費用を知るには失敗や再試行を数えたい。]
  #detail([見比べるための三枚])[#jump("atlas",[広域を見る層の配置])　#jump("history",[年表])　#jump("confluence",[技術の合流])]
]
#let term(id,name,meaning)=block(width:100%,inset:(x:2pt,y:10.5pt),stroke:(top:0.5pt+rule),above:0pt,below:0pt,breakable:false)[
  #set par(leading:5pt,justify:false)
  #grid(columns:(105pt,1fr),gutter:9pt,align:left+horizon,
    [#key(id,name)#linebreak()#loc(id)],
    text(font:serif,size:10.75pt,fill:ink,meaning))
]
#leaf("gloss",[用語集　　01　／　読むための部品],[情報が通る道を、言葉で引き直す],"",main:true,accent:sky)[
  #small[左の語から詳しい解説へ移動できる。まず「トークン」が各層を通って、次のトークンの予測になるまでを上から追ってみよう。]
  #term("token",[トークン・語彙])[モデルが文を扱う単位がトークン。その候補の集合が語彙。一つの語が複数のトークンになることもある。]
  #term("vectors",[埋め込み・ベクトル])[文字などの離散的な記号を数の並びに変えるのが埋め込み。ベクトルは、その並びを一つの量として扱う表現。]
  #term("attention",[Q・K・V])[何を探すかを表す問い合わせ、比べるための目印、渡す中身。似た目印を持つ位置から、中身を多く取り出す。]
  #term("attention",[内積とソフトマックス])[内積は成分どうしを掛けて足す照合方法。ソフトマックスは得点を正の配分に変え、全体の和を1にそろえる。]
  #term("block",[自己注意・ヘッド])[同じ列の位置どうしを比べる仕組み。一組の照合と読み出しを行う単位がヘッド。複数使えば別々の見方を学べる。]
  #term("causal",[因果マスク・RoPE])[未来の位置を参照の候補から外すのが因果マスク。数の組を回し、相対的な位置を照合に反映させるのが RoPE。]
  #term("block",[FFN・MLP])[各位置で数の組み合わせを変える部分。複数段の変換に、信号を曲げたり通す量を変えたりする仕組みを加える。]
  #term("moe",[MoE・ルーター])[複数の専門家から入力に応じて一部を選んで混ぜる方式が MoE。どこに渡すかを決めるのがルーター。]
  #term("mhc",[残差・ゲート])[処理前の情報を次の段に直接伝える道が残差経路。ある情報をどれくらい通すか調節するのがゲート。]
  #term("branches",[エンコーダ・デコーダ])[入力から使いやすい表現を作る側と、出力を作る側。別の列に保存した内容を読む操作を交差注意と呼ぶ。]
  #term("decoding",[MTP・投機的デコード])[何語か先も予測する練習が MTP。仮の続きを用意し、本体が一度に検査する生成手順が投機的デコード。]
]

#leaf("gloss2",[用語集　　02　／　記憶と生成],[どの情報が、いつまで残るか],"",accent:sky)[
  #small[まず「何を残すか」を見てから、「どこまで直接読めるか」「いつ書き換えられるか」を確認する。]
  #term("cache",[KV キャッシュ])[過去の位置から作った目印と中身を取っておく場所。次に計算するのは新しい位置の分で済む。]
  #term("budget",[MHA・GQA・MQA])[複数の問い合わせに対し、目印と中身を個別に保管、組ごとに共有、全員で共有する三つの方法。]
  #term("deepseek",[MLA])[後で複数の見方を作れるよう、一つの位置の共通成分を圧縮して保存する。位置の数自体は増え続ける。]
  #term("taxonomy",[局所注意・疎な注意])[局所注意は近くの範囲を見る。疎な注意は一部の位置や塊だけを選ぶ広い概念で、局所の窓もその一種。]
  #term("dsa",[DSA・CSA・HCA])[DSA は索引で候補を選ぶ。CSA は圧縮してからさらに選び、HCA は強く圧縮してから全体を読む。]
  #term("linear",[線形注意・KDA])[過去を数表などにまとめ、履歴全体を毎回並べずに取り出す。KDA は残す量を調節して、予測との差を書き込む。]
  #term("ssm",[RNN・SSM])[前の状態を次の計算に引き継ぐのが再帰型ネットワーク。状態空間モデルでは状態の推移と読み出しを分けて表す。]
  #term("ttt",[TTT・メタ学習])[利用中にも小さな学習器などを更新する。後でうまく適応できる初期状態や更新方法をあらかじめ学ぶのがメタ学習。]
  #term("retro",[RAG])[入力やモデルの重みに入っていない情報を、外部の資料から検索し、生成に利用する。資料の版も答えを左右する。]
  #term("diff",[自己回帰・マスク拡散])[確定した過去の続きを一つずつ書く方式と、空欄の集合から反復して復元する方式。ブロック拡散は両方を組み合わせる。]
  #term("huginn",[潜在表現・反復])[直接文字にしない途中の数値表現が潜在表現。同じ層に繰り返し通せば、重みを増やさずに計算を深くできる。]
]

#leaf("gloss3",[用語集　　03　／　試験と単位],[性能表で迷ったら、単位から確かめる],"aa aav evalm mmlup gqa2 gsm",accent:sky)[
  #term("openrank",[K・M・B・T])[およそ千、百万、十億、一兆。重みの個数か、処理したトークン数かを確かめる。文脈長の1 K は1,024を指す場合もある。]
  #term("moe",[総数と有効数])[保有する重みの個数と、一つのトークンを処理する際に使う個数。埋め込みや反復を含めるかは資料ごとに変わる。]
  #term("ssd",[GPU・HBM・SSD])[並列に計算する装置、その近くにある高速なメモリ、より大容量の記憶装置。Mamba-2 の SSD は別の略語。]
  #term("cache",[プリフィルとデコード])[入力をまとめて処理する段階と、続きを生成する段階。最初の一語までの時間と、その後の速さは別々に測る。]
  #term("llada2",[TPF と毎秒トークン数])[本体を一回通すと進む量と、1秒間に進む量。どちらも単位はトークンで、同じ文章でも分割法に左右される。]
  #term("scores",[PPL])[正しい続きをどれだけ予測できたかを数量化する。低いほどよい。拡散では上限値を報告している場合がある。]
  #term("mammix",[0-shot・5-shot])[問題と一緒に解き方の見本を何件示したか。0 は例なし、5 は5例。試験前に教材で学習した回数とは違う。]
  #term("dream",[MMLU・MMLU-Pro])[人文・理系・社会科学など多分野の選択問題。Pro は選択肢を増やし推論を重視した別の試験。]
  #term("gemma",[GPQA Diamond])[物理・化学・生物学の高度な選択問題から選んだ難しい部分集合。専門的な質問を解く力を調べる。]
  #term("curriculum",[GSM8K・AIME])[前者は小学校水準の算数の文章題、後者は米国の数学競技の問題。年度、例示、道具、試行回数に注意する。]
  #term("measure",[Pass\@1・総合指数])[1回の回答で合格する割合と、複数の試験をまとめた指数は異なる。AA の指数は版をそろえて比較する。]
  #small[本書の数値は原論文・開発元・第三者評価の公表値と、それを使った計算に基づく。掲載した機種を独自に実行して採点したものではない。]
]
