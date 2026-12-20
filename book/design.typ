#let sea = rgb("006961")
#let ink = rgb("152F40")
#let dark = rgb("10303F")
#let rust = rgb("A64223")
#let sky = rgb("315494")
#let mid = rgb("496172")
#let paper = rgb("FFFEFA")
#let mist = rgb("EFF4F5")
#let pale = rgb("E0F1EB")
#let peach = rgb("FBEADE")
#let ice = rgb("E6EDFA")
#let rule = rgb("CAD7D9")
#let sun = rgb("FFB674")
#let mint = rgb("71DBBF")
#let sans = ("Noto Sans", "Noto Sans CJK JP", "DejaVu Sans")
#let serif = ("Libertinus Serif", "Noto Serif CJK JP")
#let bib = csv("sources.tsv", delimiter: "\t")
#let db = bib.enumerate().map(((i, row)) => (row.first(), (str(i+1),row.at(1),row.at(2)))).to-dict()
#let txt(body, sz: 9pt, color: mid, bold: false) = text(font:sans, size:sz, weight: if bold {"bold"} else {"regular"},fill:color, body)
#let b(body) = txt(body,sz:10.4pt,color:ink,bold:true)
#let pg(id) = context str(counter(page).at(label(id)).first())
#let jump(id,body) = link(label(id))[#txt(body,color:sea,bold:true)#h(4pt)#txt([p.#pg(id)],color:sea)]
#let refkey(id) = {
  let (num,name,addr) = db.at(id)
  link(label("src-"+id))[#txt([#num],sz:8.5pt,color:sky,bold:true)]
  h(2.5pt)
  link(addr)[#txt([#name],sz:8.5pt,color:sea)]
}
#let setup(body) = {
  set document(title:"言語モデルのアーキテクチャ", author:"フロンティアモデル研究ノート", description:"Transformer から Mamba・拡散モデルまで、設計の系譜を図でたどる")
  set page(width:182mm,height:250mm,margin:(top:16mm,bottom:18mm,x:17mm),fill:paper,
    footer:context {
      if counter(page).get().first()>1 {
        set text(font:sans,size:8pt,fill:mid)
        line(length:100%, stroke:0.55pt+rule)
        v(1mm)
        [#link(<contents>)[目次]　#link(<index>)[機種索引]　#link(<summary>)[考察]　#link(<refs>)[資料] #h(6pt)｜#h(5pt) 言語モデルのアーキテクチャ #h(1fr)#text(weight:"bold",fill:ink)[#counter(page).display("1")]]
      }
    }, footer-descent: 28%)
  set text(font:serif, lang:"ja",size:11.7pt,fill:ink, cjk-latin-spacing:auto)
  set par(leading:0.82em,spacing:1.3em,justify:true)
  show strong: it => text(font:sans,weight:"bold",size:0.957em,fill:sea,it.body)
  body
}
#let leaf(id,tag,title,refs,body, main:false, accent:sea) = {
  pagebreak(weak:true)
  block(above:0pt,below:12pt,inset:(bottom:4pt))[
    #box(width:11pt,height:5pt,fill:accent) #h(3pt)
    #txt(tag,sz:9.0pt,color:accent,bold:true)
    #h(1fr) #txt([比較研究　／　2026.12],sz:7.9pt,color:mid)
    #v(9pt)
    #metadata(refs.split(" "))
    #show heading: it => {
      set par(leading:5pt,justify:false)
      block(above:0pt,below:0pt)[#txt(title,sz:17pt,color:ink,bold:true)]
    }
    #heading(level:if main {1}else{2},outlined:true)[#tag　｜　#title]#label(id)
  ]
  body
  if refs != "" {
    v(1fr)
    block(width:100%, above:6pt,below:0pt)[
      #set par(leading:2.4pt,justify:false)
      #txt([資料],sz:8.0pt,bold:true)
      #h(2pt)#for id in refs.split(" ") { box(refkey(id));h(7pt) }
    ]
  }
}
#let sub(body) = block(above:13pt,below:6pt,inset:(top:2pt,bottom:1pt))[#txt(body,sz:11.5pt,color:sea,bold:true)]
#let lead(body) = block(above:8pt,below:11pt)[#set par(leading:6.5pt)
  #text(font:sans, size:11.2pt,fill:ink,body)]
#let small(body) = block(above:7pt,below:9pt)[#set par(leading:5pt);#txt(body,sz:9.8pt)]
#let fig(title,caption,body) = block(width:100%,above:15pt,below:14pt,breakable:false,inset:(x:11pt,y:11pt),fill:mist,radius:4pt)[
  #set text(font:sans, size:9.2pt)
  #set par(leading:5pt,spacing:7pt,justify:false)
  #txt(title,color:sea,bold:true,sz:9.5pt)
  #v(5pt)
  #body
  #if caption!=none {
    v(4pt)
    txt(caption,sz:9.0pt)
  }
]
#let node(body, ..args, sz:9.5pt, width:100%, weight:true, inset:6pt) = box(width:width,inset:(x:3pt,y:inset),fill:args.pos().at(0,default:white),radius:2.8pt)[#align(center+horizon)[#txt(body,sz:sz,color:args.pos().at(1,default:ink),bold:weight)]]
#let flow(..items) = {
  let cells=items.pos()
  let cols=()
  let vals=()
  for (i,x) in cells.enumerate() {
    if i>0 {cols.push(15pt);vals.push(txt([→],sz:11pt,color:mid,bold:true))}
    cols.push(1fr)
    vals.push(x)
  }
  grid(columns:cols,align:center+horizon,..vals)
}
#let chain(..items) = flow(..items.pos().enumerate().map(((i,x))=> if i==items.pos().len()-1 {node(x,sea,white)} else {node(x)}))
#let dat(cols,..cells) = {
  set text(font:sans,size:10.0pt,fill:ink)
  set par(leading:4pt,justify:false)
  let n=cols.len()
  let vals=cells.pos()
  table(columns:cols,stroke:none,align:left+horizon, inset:(x:5pt,y:6.6pt),fill:(x,y)=> if y==0{ink}else if calc.odd(y){mist}else{rgb("F8F9F8")},
    ..vals.enumerate().map(((i,v))=>if i < n {text(size:9.3pt,weight:"bold",fill:white,v)}else{v}))
}
#let bar(name, val, cap, desc, color:sea, lab:85pt, last:52pt) = {
  grid(columns:(lab,1fr,last),gutter:6pt,align:(left+horizon,left+horizon,right+horizon),
    txt(name,sz:8.7pt,color:ink),
    box(width:100%,height:8pt,fill:white,radius:1pt)[#place(left+top,box(width:val/cap*100%,height:8pt,fill:color,radius:1pt))],
    txt(desc,sz:9.1pt,bold:true,color:color))
}
#let stripe(colors,h:14pt) = grid(columns:(1fr,)*colors.len(),column-gutter:1.5pt,..colors.map(c=>rect(height:h,width:100%,fill:c,radius:1pt,stroke:none)))
#let swatch(c) = box(height:7pt,width:7pt,fill:c)
