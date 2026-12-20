#import "design.typ": *

#leaf("kimi",[04　Kimi],[Kimi　線形注意と疎な注意の併用],"k2 kthink k25 k26 dan delta gdn kda k3rep k3 k31 k31c attnres",main:true)[
  K2 系の MLA と Kimi Linear の状態更新が K3 で合流した。線形注意はキーと値の対応を行列に集約する。同じキーに異なる値を加算し続けると、過去の値が新しい値の読み出しに干渉する。

  #sub[DeltaNet から Kimi Delta Attention（KDA）へ]

  $ S' = S + beta (v - S k) k^T $

  #small[単純化した DeltaNet の更新。S と S′ は更新前後の行列、k は単位長のキー、v は目標の値、β は更新率。右肩 T は転置を示す。Sk が現在の予測であり、差分のみを書き込む。]

  KDA は更新前に成分別の保持率を適用する。情報ごとに保持期間を変えられる一方、状態の容量は固定される。K3 は位置別の KV に戻れる広域層を併用する。

  #fig([先頭4層の構成　両機種とも全93層中69層が KDA],none)[
    #grid(columns:(64pt,1fr,1fr,1fr,1.35fr),gutter:4pt,align:left+horizon,
      [K3],..(node([KDA],sea,white),)*3,node([全体 MLA],sky,white),
      [K3.1 Pro],..(node([KDA],sea,white),)*3,node([選択 DSA],rust,white))
    ]

  #sub[混合比の比較実験]
  #dat((1.7fr,1fr,1fr,1fr,1fr,1fr),
    [KDA：MLA],[0 対 1],[1 対 1],[3 対 1],[7 対 1],[15 対 1],
    [検証 PPL],[5.77],[5.66],[*5.65*],[5.70],[5.82])

  #small[Kimi Linear 表1。16層・16ヘッド、演算予算を統一。PPL は正解トークンに割り当てた確率の幾何平均の逆数で、同一評価条件では低いほど良い。3対1と1対1の差は0.01。]

  #sub[製品版の構成]
  K3 を基に追加学習した K3.1 Pro は、広域層で最大2,048位置を選ぶ。MoE では896個から16個を選択し、共有専門家2個を併用する。K3 の AttnRes は同一位置の先行層の出力を重み付けし、Stable LatentMoE は専門家への伝送時に特徴次元を縮小する。両者の目的はそれぞれ層間伝達と通信量の削減である。
]
