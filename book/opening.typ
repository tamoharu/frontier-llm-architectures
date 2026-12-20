#import "design.typ": *
#page(fill:dark,footer:none,margin:(x:18mm,top:20mm,bottom:15mm))[
  #set text(font:sans,fill:white)
  #set par(justify:false)
  #text(size:9.4pt,tracking:1.2pt,fill:mint,weight:"bold")[技術総説　　改訂版]#h(1fr)#text(size:9.4pt)[2026　12]
  #v(8pt)
  #line(length:100%,stroke:0.7pt+rgb("476675"))
  #v(17mm)
  #text(font:serif,size:28pt,weight:"bold")[言語モデルの]#v(7pt)
  #text(font:serif,size:28pt,weight:"bold")[アーキテクチャ]
  #v(12pt)
  #text(size:13pt,fill:mint)[長文処理・状態更新・拡散生成の比較]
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
  #text(size:9pt,fill:mint)[15機種の公開仕様と評価　　文献調査　2026年12月20日]
]

#leaf("contents",[要旨・目次],[対象と比較方法],"aa aav",main:true)[
  主要な言語モデル15機種に加え、状態空間モデルと拡散言語モデルの比較実験を調査した。長文処理を制約する要因を、履歴の保存量、参照時の計算量、生成に必要な逐次処理の三つに分け、各方式がどの費用を削減するかを比較した。

  公開設定を照合した6機種は、線形注意または局所注意を広域参照と併用していた。状態空間モデルの比較実験でも注意層を加えた構成が Mamba-2 単独より高い正答率を示した。一方、拡散生成では同時に予測できる位置数を増やしても、正答率と処理速度がともに向上するとは限らない。

  #sub[目次]
  #let item(id,a,b)=link(label(id))[#block(width:100%,stroke:(bottom:0.5pt+rule),inset:(y:6pt))[
    #grid(columns:(125pt,1fr,22pt),align:(left,left,right),txt(a,bold:true,color:sea),txt(b,sz:9.4pt),txt([#pg(id)],bold:true))
  ]]
  #item("token",[01　基礎理論],[自己注意、KV キャッシュ、MoE])
  #item("index",[02　比較対象],[総合指数・配布条件・層配置])
  #item("deepseek",[03　DeepSeek],[潜在表現、索引、因果エンコーダ])
  #item("kimi",[04　Kimi],[線形注意と広域参照の比率])
  #item("glm",[05　層の設計],[GLM、Ling、Inkling、Mistral])
  #item("ergo",[06　長文処理と評価],[Ergo、MiMo、Hy4、Step、MiniMax、Muse])
  #item("ssm",[07　状態空間モデル],[Mamba 系列と混合型の比較])
  #item("xlstm",[08　記憶と計算],[再帰、畳み込み、TTT、検索、量子化])
  #item("diff",[09　拡散言語モデル],[LLaDA、Dream、DiffusionGemma、GLaD])
  #item("summary",[10　考察],[比較結果と適用範囲])
  #item("refs",[参考文献],[原論文・公開設定・評価資料　148件])

  #small[調査日　2026年12月20日。性能は第三者評価と開発元の報告値。独自の追試は行っていない。各頁下部の番号は文献一覧、資料名は原文に対応する。]
]
