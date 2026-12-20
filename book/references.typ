#import "design.typ": *
#let references(id,n,title,start,count) = {
  leaf(id,[参考文献　　#(n) / 10　　　#(start+1)–#(start+count)],title,"",main:n==1,accent:sky)[
    #set par(leading:4.4pt,spacing:0pt,justify:false)
    #if n==1 {
      small[本文の資料番号からこの一覧へ、短い資料名と下の題名から原文へ、右端から最初の参照ページへ移動できる。紙では arXiv 番号や配布名を手掛かりに原文を探せる。]
    } else {
      small[題名から原文へ、右端から本文へ移動できる。評価表と配布設定は2026年12月20日調査。]
    }
    #v(5pt)
    #for (offset,row) in bib.slice(start,start+count).enumerate(){
      let key = row.at(0)
      let num = start + offset + 1
      let url = row.at(2)
      let title = row.at(3)
      let type = row.at(4)
      let item=block(width:100%,above:0pt,below:0pt,breakable:false,stroke:(top:0.45pt+rule),
        inset:(x:2.5pt,y:if count>=16 {6.1pt} else if count>=15 {7.1pt} else {8.3pt}))[
          #grid(columns:(22pt,1fr),column-gutter:5pt,align:top+left,
            txt([#num],sz:9.6pt,bold:true,color:sky),
            [#link(url)[#txt(title,sz:9.65pt,color:ink)]
            #linebreak()
            #txt(type,sz:8.0pt,color:sea) #h(1fr) #context {let uses=query(metadata).filter(e=> e.value.contains(key)); if uses.len()>0 {let loc=uses.first().location();link(loc)[#txt([#row.at(1)　p.#counter(page).at(loc).first()],sz:8.3pt,color:sky)]}}]
          )
        ]
      [#item#label("src-"+key)]
    }
  ]
}

#references("refs",1,[基礎理論と Transformer],0,16)
#references("refs2",2,[評価基準、専門家、推論時の計算],16,13)
#references("refs3",3,[DeepSeek と圧縮・再利用],29,15)
#references("refs4",4,[Kimi と線形注意],44,13)
#references("refs5",5,[GLM、Ling、Inkling],57,14)
#references("refs6",6,[Mistral、Ergo、Hy4],71,15)
#references("refs7",7,[MiMo、Step、MiniMax、Muse],86,16)
#references("refs8",8,[状態空間と再帰型モデル],102,16)
#references("refs9",9,[入力表現・量子化・記憶],118,15)
#references("refs10",10,[拡散による文章生成],133,15)
