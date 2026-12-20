#import "design.typ": *
#page(fill:dark,footer:none,margin:(x:18mm,top:20mm,bottom:15mm))[
  #set text(font:sans,fill:white)
  #set par(justify:false)
  #text(size:9.4pt,tracking:1.2pt,fill:mint,weight:"bold")[フロンティアモデル研究ノート]#h(1fr)#text(size:9.4pt)[2026　12]
  #v(8pt)
  #line(length:100%,stroke:0.7pt+rgb("476675"))
  #v(17mm)
  #text(font:serif,size:32pt,weight:"bold")[言語モデルは]#v(4pt)
  #text(font:serif,size:32pt,weight:"bold")[どう読むか、]#v(4pt)
  #text(font:serif,size:32pt,weight:"bold")[どう書くか。]
  #v(12pt)
  #text(size:12.5pt,fill:mint)[一つの引き継ぎメモからたどる設計の系譜]
  #v(1fr)
  #block(width:100%,height:64mm)[
    #for i in range(19) {
      let x = 4mm + i * 7.6mm
      for j in range(8) {
        let y=9mm + j * 6.4mm + calc.sin(i*22deg+j*8deg)*4.8mm
        let y2=9mm + j * 6.4mm + calc.sin((i+1)*22deg+j*8deg)*4.8mm
        if i < 18 {place(top+left,dx:x,dy:y, line(end:(7.6mm, y2 - y),stroke:0.48pt+rgb("446678")))}
        if (i+j*3) < 23 and calc.rem(i+2*j,4)==0 {
          place(left+top,dx:x,dy:y,line(end:(7.6mm*(17-i), 30mm - y),stroke:0.48pt+rgb("448C8B")))
        }
        let cc=if (j+i*2)==12 or (i==17 and j==4) {sun} else if calc.rem(i+j,3)==0 {mint} else {rgb("79A1AE")}
        let rad=if cc==sun {1.75mm}else if cc==mint {1.0mm} else {0.62mm}
        place(left+top,dx:x - rad,dy:y - rad, circle(radius:rad,fill:cc,stroke:none))
      }
    }
  ]
  #v(1fr)
  #line(length:100%,stroke:0.7pt+rgb("476675"))
  #v(5pt)
  #text(size:11pt,weight:"bold")[Transformer　／　Kimi　／　DeepSeek　／　Mamba　／　拡散言語モデル]
  #v(4pt)
  #text(size:9pt,fill:mint)[基礎から読む図解版　　設計・性能・公開範囲]
]
#leaf("intro",[はじめに　　観測所の夜勤],[青い箱は、いまどこにある？],"",main:true)[
  月のない晩、交代のために山頂の観測所へ着いたとする。今夜の最初の仕事は、望遠鏡の予備レンズを取りに行くことだ。引き継ぎメモを開くと、こんな記録がある。

  #fig([観測所の作業記録　／　本書を通して使う架空の例],none)[
    #grid(columns:(48pt,1fr),row-gutter:7pt,align:left+horizon,
      txt([16時],bold:true),[予備レンズは青い箱に入れた。青い箱は *棚 A17* にある。],
      txt([17時],bold:true),[赤い箱を棚 B12 に移した。中身はケーブル。],
      txt([途中],bold:true),[……気温、雲、来訪者の記録が千行続く……],
      txt([20時],bold:true),[結露を避けるため、#symbol[青い箱だけ棚 C04 へ移動]。],
      txt([21時],bold:true),[赤い箱を棚 B15 へ移動。],
      txt([質問],color:sea,bold:true),node([予備レンズを取りに行くなら、どの棚？],sea,white))
  ]

  答えは *C04* 。簡単に見えて、三つの仕事が潜んでいる。遠い記録から「レンズは青い箱の中」を探す。箱の置き場所だけを更新する。最後の行にある赤い箱の移動は無視する。

  人間なら、初めから全部読み直してもよいし、手元の紙に最新の置き場所を書き続けてもよい。初めに何を質問されるか分からないことが、この問題の面白いところだ。「最初はどこだった？」と聞かれたら、最新の場所しか残さなかった人が困る。

  #sub[一つのメモから、三つの問いへ]
  言語モデルも、過去をどう残し、必要な情報にどれだけ計算を使い、どんな順序で答えを作るかを決める必要がある。設計者の選択は、長い会話を続ける費用や、古い情報に引きずられる失敗にどう関わるのだろうか。

  #detail([本書の約束])[観測所は架空の作例だ。性能値は原論文、開発元、第三者評価の報告に基づく。独自の追試は行っていない。「私の見方」は、公開された事実を踏まえた筆者の解釈だ。]
]
#leaf("contents",[案内　　目次],[この本の歩き方],"")[
  #let row(n,id,name,desc,color:sea)=link(label(id))[#block(width:100%,above:0pt,below:0pt,stroke:(bottom:0.48pt+rule),inset:(y:10.1pt))[
    #set par(justify:false,leading:4pt)
    #grid(columns:(22pt,152pt,1fr,20pt),gutter:5pt,align:(left+horizon,left+horizon,left+horizon,right+horizon),
      txt(n,color:color,sz:9.4pt,bold:true),txt(name,color:ink,sz:10.2pt,bold:true),txt(desc,sz:9.0pt),txt([#pg(id)],sz:10.4pt,color:color,bold:true))
  ]]
  #lead[初めてこの分野を読むなら、観測所のメモが一つの答えになるまでを第1章で追ってほしい。数式はいったん飛ばしても、その先の図で話を追える。]
  #row([01],"map",[答えが生まれるまで],[トークン、注意、記憶、専門家])
  #row([02],"measure",[性能表を読む],[総合指数と個別試験の使い分け],color:sky)
  #row([03],"deepseek",[DeepSeek],[記録を圧縮し、読む仕事を分ける])
  #row([04],"kimi",[Kimi],[更新と再検索を組み合わせる])
  #row([05],"glm",[GLM・Ling・Inkling・Mistral],[層のつなぎ方、状態の直し方],color:sky)
  #row([06],"ergo",[長い仕事を支える設計],[Ergo、Hy4、MiMo、Step、MiniMax、Muse])
  #row([07],"ssm",[Mamba と状態空間モデル],[入力ごとに、残す情報を選ぶ],color:rust)
  #row([08],"xlstm",[記憶と計算を作り直す],[再帰、畳み込み、重みの更新、反復],color:rust)
  #row([09],"diff",[拡散言語モデル],[空欄から文章を復元していく],color:rust)
  #row([10],"history",[合流する系譜],[年表と設計のつながり、観測所の結末])

  #sub[気になる問いから読み始めるなら]
  #small[*どの機種が強い？*　#jump("openrank",[公開重み])　→　#jump("closedrank",[非公開機種])　→　#jump("atlas",[層の配置図])]
  #v(4pt)
  #small[*なぜ長い文は重い？*　#jump("cache",[保存の費用])　→　#jump("ced",[DeepSeek の分業])　→　#jump("ssd",[M4 の先読み])]
  #v(4pt)
  #small[*記憶はどこにある？*　#jump("delta",[上書き])　→　#jump("mamba",[選択])　→　#jump("titans",[驚き])　→　#jump("test",[何を試すか])]
  #v(4pt)
  #small[*一度に書くと速い？*　#jump("decoding",[下書き])　→　#jump("mask",[空欄])　→　#jump("llada2",[訂正])　→　#jump("mercury",[待ち時間])]

  #detail([巻末])[#jump("index",[機種索引])　#jump("indexstate",[記憶編])　#jump("indexwrite",[生成編])　#jump("gloss",[用語集])　#jump("refs",[出典]) ]
  #small[章名を押すと本文へ。各ページ下の資料番号は巻末へ、短い資料名は原文へつながる。]
]
