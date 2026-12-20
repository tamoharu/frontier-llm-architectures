#import "design.typ": *
#set document(title:"フロンティア言語モデルの系譜",author:"フロンティアモデル研究ノート")
#set page(width:420mm,height:297mm,margin:(x:12.5mm,y:11mm),fill:paper)
#set text(font:sans,lang:"ja",size:10pt,fill:ink)
#set par(leading:4pt,spacing:0pt,justify:false)
#let source(id,body)=link(db.at(id).at(2),body)
#let arrow(col) = box(width:15pt,height:12pt)[
  #place(left+top,dx:0.5pt,dy:6pt,line(end:(13pt,0pt),stroke:0.95pt+col))
  #place(left+top,dx:9.5pt,dy:3pt,line(end:(4pt,3pt),stroke:0.95pt+col))
  #place(left+top,dx:9.5pt,dy:9pt,line(end:(4pt,-3pt),stroke:0.95pt+col))
]
#let prior(name,sub) = align(center)[#txt(name,sz:10.8pt,color:ink,bold:true)#linebreak()#txt(sub,sz:9.15pt)]
#let model(id,name,n,col) = source(id,block(width:100%,fill:col,inset:(x:6pt,y:4pt),radius:2pt)[
  #grid(columns:(1fr,18pt),align:(left+horizon,right+horizon),
    txt(name,sz:10.45pt,color:white,bold:true),
    txt(str(n),sz:11pt,color:white,bold:true))
])
#let frame(cols,content)=grid(columns:cols,align:left+horizon,column-gutter:4pt,..content)
#let cols=(81pt,110pt,15pt,110pt,15pt,160pt,1fr)
#let lane(family,pg,left,middle,latest,ex,col) = block(width:100%,height:50pt,stroke:(bottom:0.5pt+rule))[
  #align(horizon)[#frame(cols,(
    [#txt(family,sz:11.35pt,color:col,bold:true)#linebreak()#txt([本編 #pg],sz:8.9pt)],
    left,arrow(col),middle,arrow(col),latest,
    block(inset:(left:3pt))[#set par(leading:4.4pt);#txt(ex,sz:10.2pt,color:ink)]))]
]
#let pair(a,b)=stack(dir:ttb,spacing:2.2pt,a,b)
#let fork(col) = box(width:18pt,height:32pt)[
  #place(left+top,dy:16pt,line(end:(6pt,0pt),stroke:1pt+col))
  #place(left+top,dx:6pt,dy:4pt,line(end:(0pt,24pt),stroke:1pt+col))
  #for y in (4pt,28pt) {
    place(left+top,dx:6pt,dy:y,line(end:(11pt,0pt),stroke:1pt+col))
    place(left+top,dx:13pt,dy:y - 2.6pt,line(end:(4pt,2.6pt),stroke:1pt+col))
    place(left+top,dx:13pt,dy:y + 2.6pt,line(end:(4pt,-2.6pt),stroke:1pt+col))
  }
]
#let pathway(id,body,col,base) = if id=="" {node(body,base,col,sz:9.6pt,inset:5.2pt)}else{source(id,node(body,base,col,sz:9.6pt,inset:5.2pt))}
#let route(title,p,root,a,b,c,d,note,col,bg) = block(width:100%,height:102.3pt,stroke:(bottom:0.5pt+rule),inset:(y:9.3pt))[
  #txt(title,sz:11.4pt,bold:true,color:col)#h(1fr)#txt([本編 #p],sz:8.7pt)
  #v(7pt)
  #grid(columns:(1fr,18pt,1.16fr,15pt,1.25fr),gutter:3.2pt,align:center+horizon,
    pathway(..root,white,col),fork(col),
    stack(dir:ttb,spacing:3pt,pathway(..a,col,bg),pathway(..c,col,bg)),stack(spacing:11pt,arrow(col),arrow(col)),
    stack(dir:ttb,spacing:3pt,pathway(..b,col,bg),pathway(..d,col,bg)))
  #v(7pt)
  #txt(note,sz:9.85pt,color:ink)
]
#let title(n,t)=block(width:100%,inset:(bottom:5pt),stroke:(bottom:1.3pt+ink))[
  #txt(n,bold:true,sz:13.5pt,color:rust)　#txt(t,sz:14.1pt,bold:true,color:ink)
]
#grid(columns:(1fr,1fr),align:(left+horizon,right+horizon),
 [#text(size:25.5pt,weight:"bold")[フロンティア言語モデルの系譜]],
 [#txt([『言語モデルのアーキテクチャ』　別紙　／　2026年12月20日],sz:10.5pt,color:sea,bold:true)])
#v(8pt)
#text(font:serif,size:12.5pt)[左図は15機種の世代と公開仕様、右図は系列を横断する主要な設計手法を示す。数値は2026年12月20日時点の公表値。]
#v(16pt)
#grid(columns:(680pt,1fr),gutter:25pt,
 [#title([01],[15機種の技術系譜])
  #block(width:100%,height:24pt)[#align(horizon)[
    #frame(cols,(
      txt([系列],bold:true),align(center,txt([出発点],bold:true)),[],
      align(center,txt([前の世代・要素技術],bold:true)),[],
      [  #txt([比較機種],bold:true)#h(1fr)#txt([AA],bold:true)#h(6pt)],txt([主要な設計変更],bold:true)))
  ]]
  #line(length:100%,stroke:0.5pt+rule)
  #lane([DeepSeek],[9–10],prior([V2 → V3.2],[圧縮と索引]),prior([V4 → V4.1],[入力と生成を分業]),model("ds1214",[V4.1 Flash 1214],38,sea),[エンコーダが広域 KV を生成。V4.1 初版は入力8 B、生成16 B。],sea)
  #lane([Kimi],[11],prior([K2 ＋ Kimi Linear],[専門家と状態更新]),prior([K3],[KDA ＋ 広域 MLA]),model("k31",[K3.1 Pro],43,sea),[69層で状態を更新し、24層で過去の位置を選ぶ。],sea)
  #lane([GLM],[12],prior([GLM-4.5],[大規模な専門家]),prior([GLM-5],[疎な注意 DSA]),model("glm",[GLM-5.3-Flash],26,sea),[状態と索引に加え、層の間で残差4経路を再結合。],sea)
  #lane([Ling],[12],prior([KDA ＋ MLA],[更新と広域参照]),prior([3.1 Flash 1019],[63層と9層]),model("ling",[3.2 Flash],29,sea),[KDA 63層と MLA 9層の構成を維持。],sea)
  #lane([Mistral],[14],prior([7B → Mixtral],[窓と専門家]),prior([共同事前学習],[GDP ＋ 疎な MQA]),pair(model("flash",[5 Flash],37,sea),model("nano",[5 Nano],33,sea)),[1トークンで状態を3回更新。専門家の一部を注意と並列実行。],sea)
  #lane([Tencent],[16],prior([Hy3 Preview],[前世代]),prior([DSA ＋ IndexCache],[位置の選択を再利用]),model("hy4",[Hy4],32,sea),[索引の結果を後の層と候補生成器の両方に渡す。],sea)
  #lane([Amazon],[15],prior([移動窓 ＋ GQA],[親モデル未確認]),prior([局所層と全域層],[3対1で交互に配置]),model("ergo",[Ergo],35,sky),[広域層の照合には明示的な位置情報を加えない。],sky)
  #lane([Inkling],[13],prior([Inkling-Small],[局所と広域]),prior([第2世代],[局所5層と広域1層]),pair(model("ink",[2 Small],28,sky),model("inkmini",[2 Mini],19,sky)),[Small は48層。Mini は24層を持ち、中盤12層を3回適用する。],sky)
  #lane([Xiaomi],[15],prior([MiMo-V2-Flash],[128位置の窓]),prior([V2.5],[画像・動画・音声]),model("miAA",[MiMo-V2.6-Pro ＊],27,sky),[公開 Pro-RL は窓60層と全域10層を組み合わせる。],sky)
  #lane([StepFun],[17],prior([Step 3.5 Flash],[世代の出発点]),prior([5 Preview],[低幅・全92段]),model("step",[Step 5],36,rust),[局所注意とブロック選択。正式版の段数は未確認。],rust)
  #lane([MiniMax],[17],prior([Text-01],[線形注意を併用]),prior([M3],[ブロック選択]),model("m4",[M4],43,rust),[全68層で MSA2。二層先に必要なKV を SSD から先読み。],rust)
  #lane([Meta Muse],[18],prior([Spark 1.3],[開発元の比較対象]),prior([Wonder 系],[記憶と作業の持続]),pair(model("muse",[Wonder],40,rust),model("muse",[Wonder Full],46,rust)),[内部の層構成は未確認。別の公開機種 Spark Open は62層。],rust)
 ],
 [#title([02],[設計課題別の分類])
  #v(9pt)
  #route([KV キャッシュの削減],[5・9],("tr",[注意機構]),("gqa",[ヘッド間で共有]),("ergo",[GQA と Ergo]),("dv2",[低次元に射影]),("k2",[MLA と Kimi K2]),[共有や圧縮で保存量を抑える。索引を足せば読む範囲も選べる。],sky,ice)
  #route([固定次元の状態更新],[11・19–21],("",[状態を持つ]),("s4",[HiPPO → S4]),("mamba3",[Mamba 1・2・3]),("delta",[線形注意と差分]),("kda",[KDA ／ GDP]),[Mamba は入力に応じて状態を変える。差分更新は古い対応を直す。],sea,pale)
  #route([推論時の適応],[24–25],("",[重みの更新]),("ttt",[特徴の再構成]),("titans",[TTT ／ Titans]),("e2e",[次トークン予測]),("e2e",[TTT-E2E]),[文書検索を使う RAG は、推論中の重み更新を必要としない。],sea,pale)
  #route([選択的な実行と重みの共有],[6・13],("",[条件付き計算]),("moe",[専門家の選択]),("dmoe",[MoE の専門家]),("univ",[層の反復]),("huginn",[Inkling Mini ／ Huginn]),[MoE は有効パラメータ数を抑え、反復層は重みを共有する。],sky,ice)
  #route([マスク拡散の初期化],[26–28],("",[欠損の復元]),("llada",[初期重みから訓練]),("llada",[LLaDA 8B]),("dream",[既存の重みを転用]),("llada2",[Dream ／ LLaDA 2]),[ブロック拡散では確定済みの区間の KV を再利用する。],rust,peach)
  #route([拡散過程の復元対象],[28–29],("",[反復して復元]),("gemcard",[出力の文章]),("diffgem",[DiffusionGemma]),("glad",[圧縮された推論]),("glad",[GLaD]),[反復回数と1回の処理時間が生成の遅延を左右する。],rust,peach)
 ])
#v(1fr)
#block(width:100%,fill:dark,radius:3pt,inset:(x:14pt,y:10pt))[
  #grid(columns:(1.13fr,1fr,1fr),column-gutter:24pt,
    [#txt([凡例],sz:10.4pt,bold:true,color:mint)#v(5pt)
    #txt([青緑は圧縮・更新・選択、青は局所注意、橙は重み非公開。矢印は世代・技術の関係を示し、直接の重み継承を意味しない。],sz:9.45pt,color:white)],
    [#txt([点数と条件],sz:10.4pt,bold:true,color:mint)#v(5pt)
    #txt([#source("aav",[AA は Artificial Analysis 総合指数 v5.1])。9評価を集約し、高いほどよい。正答率とは異なる。B は10億個の重み。＊ 評価版と配布版の同一性は未確認。],sz:9.45pt,color:white)],
    [#txt([本編の参照先],sz:10.4pt,bold:true,color:mint)#v(5pt)
    #txt([機種名から原資料へ移動できる。総合評価は7頁、層配置は8頁、状態空間モデルは19–21頁、拡散は26–29頁、文献は31–40頁。],sz:9.45pt,color:white)])
]
