#import "design.typ": *

#leaf("index",[02　比較対象],[15機種の総合評価と公開範囲],"aa aav ds41 miAA inkmini m4 step muse",main:true)[
  #small[Artificial Analysis（AA）Intelligence Index v5.1。2026年12月20日取得。実務・科学など9評価の加重指数で、高いほど良い。B は10億パラメータ。機種名から各節へ移動できる。]

  #small[AA 26点以上で配布系列を確認した候補に、反復構造を持つ Inkling 2 Mini と、比較対象として選定した重み非公開の4機種を加えた。全モデルの順位表ではない。]

  #dat((2fr,0.43fr,0.95fr,1.17fr,1.22fr),
  [機種],[AA],[配布条件],[総数 / 有効 B],[機構・評価対象],
  link(<muse>)[#txt([Muse Wonder Full＊],sz:9pt,color:sea,bold:true)],[46],[非公開],[—],[汎化性能の評価],
  link(<kimi>)[#txt([Kimi K3.1 Pro],sz:9pt,color:sea,bold:true)],[43],[独自],[2,800 / 104],[KDA・DSA],
  link(<step>)[#txt([MiniMax M4＊],sz:9pt,color:sea,bold:true)],[43],[非公開],[2,740 / 66],[MSA2],
  link(<muse>)[#txt([Muse Wonder＊],sz:9pt,color:sea,bold:true)],[40],[非公開],[—],[会話間の記憶],
  link(<ced>)[#txt([DeepSeek V4.1 Flash 1214＊],sz:9pt,color:sea,bold:true)],[38],[MIT],[552 / 8・16],[CED・CSA2],
  link(<mistral>)[#txt([Mistral 5 Flash＊],sz:9pt,color:sea,bold:true)],[37],[独自],[422.1 / 24.1],[GDP・MQA],
  link(<step>)[#txt([Step 5],sz:9pt,color:sea,bold:true)],[36],[非公開],[—],[ブロック選択],
  link(<ergo>)[#txt([Amazon Ergo],sz:9pt,color:sea,bold:true)],[35],[独自],[1,100 / 55],[局所・全域],
  link(<mistral>)[#txt([Mistral 5 Nano＊],sz:9pt,color:sea,bold:true)],[33],[独自],[95.2 / 6.7],[GDP・MQA],
  link(<hy>)[#txt([Tencent Hy4],sz:9pt,color:sea,bold:true)],[32],[独自],[770 / 49],[索引共有],
  link(<glm>)[#txt([Ling 3.2 Flash],sz:9pt,color:sea,bold:true)],[29],[MIT],[560 / 25],[KDA・MLA],
  link(<ink>)[#txt([Inkling 2 Small],sz:9pt,color:sea,bold:true)],[28],[Apache 2.0],[594 / 17],[局所・全域],
  link(<ergo>)[#txt([MiMo-V2.6-Pro],sz:9pt,color:sea,bold:true)],[27],[要照合],[約1,000 / 42],[局所・全域],
  link(<glm>)[#txt([GLM-5.3-Flash＊],sz:9pt,color:sea,bold:true)],[26],[MIT],[320 / 18],[DSA・mHC],
  link(<ink>)[#txt([Inkling 2 Mini],sz:9pt,color:sea,bold:true)],[19],[Apache 2.0],[26.4 / 5.4],[層の反復])

  #small[＊は max 設定。独自は配布条件がモデル固有、非公開は重みの配布を確認できない機種。公開の判定は重みを対象とし、学習データの公開は要件に含めていない。]

  #small[DeepSeek の規模は初版の言語部で、有効数は入力時と生成時の順。Hy4 は言語部、Mini は反復を含む延べ数。MiMo の指数と公開 RL 版の対応は未確認。]
]

#leaf("atlas",[02　比較対象],[局所注意・線形注意と広域参照の配置],"k31c glmc inksc inkmc ergojson mimoc")[
  広域参照層の比率が近いモデルでも、広域層の間に使う演算は異なる。以下は配布された設定ファイルから各層の方式を抽出し、入力側から順に並べた結果である。

  #fig([公開された層配置　／　1区画が1層、左端が第1層],[各行は同じ縮尺。Mini は重みを保存している24層を表示し、中央12層の追加実行は省略。])[
    #let row(n,far,c) = grid(columns:(1fr,)*93,column-gutter:0.55pt,..range(n).map(i=>rect(width:100%,height:14pt,fill:if far(i+1){rust}else{c},stroke:none)))
    #txt([Kimi K3.1 Pro　　93層中24層が DSA],bold:true)
    #row(93,i=>calc.rem(i,4)==0 or i==93,sea)
    #txt([GLM-5.3-Flash　　45層中11層が DSA],bold:true)
    #row(45,i=>calc.rem(i,4)==0,sea)
    #txt([Inkling 2 Small　　48層中8層が広域],bold:true)
    #row(48,i=>calc.rem(i,6)==0,sky)
    #txt([Inkling 2 Mini　　24層中4層が広域],bold:true)
    #row(24,i=>calc.rem(i,6)==0,sky)
    #txt([Amazon Ergo　　64層中16層が広域],bold:true)
    #row(64,i=>calc.rem(i,4)==0,sky)
    #txt([MiMo-V2.6-Pro-RL　　70層中10層が広域],bold:true)
    #row(70,i=>(1,8,16,24,32,40,48,56,63,70).contains(i),sky)
    #v(6pt)
    #swatch(sea) 状態更新型の線形注意　　#swatch(sky) 局所の窓　　#swatch(rust) 広域参照
  ]

  #sub[Kimi と Ergo の比較]

  Kimi K3.1 Pro は線形注意で過去を固定次元の状態に集約し、広域層で索引が選んだ位置を参照する。Ergo は局所層で近傍の位置別表現を保持し、広域層で全履歴を参照する。

  #small[両者の広域層は概ね4層に1層である。比率が等しくても、保存対象と精密な照合の範囲が異なるため、同じ処理量にはならない。]
]
