#import "@preview/cetz:0.2.2"

// 1. 基本頁面與字體設定
#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.5cm),
  header: align(right)[ #text(size: 9pt, gray)[ 2026 國中數學進度班 - 專屬講義 ] ],
  footer: align(center)[ #counter(page).display() ],
)

#import "@preview/cetz:0.2.2"

// 設定中文字體 (請確保 Ubuntu 有安裝 Noto Sans CJK TC)
#set text(font: ("Linux Libertine", "Noto Sans CJK TC"), size: 11pt)
#set heading(numbering: "一.")

// 2. 定義「題目框」函數 (方便重複呼叫)
#let mathbox(title: "例題", body, color: blue) = {
  rect(
    width: 100%,
    stroke: 0.5pt + color,
    inset: 12pt,
    radius: 3pt,
    fill: color.lighten(95%),
  )[
    #text(fill: color, weight: "bold")[#title] \
    #v(5pt)
    #body
  ]
}

// --- 講義內容開始 ---

= 聯立方程式的應用

== 焦點：代入消去法
當我們面對兩個未知數時，目標是先「消滅」一個未知數。

#mathbox(title: "老師講解 1", color: blue)[
  解聯立方程式 $ cases(x + y = 10, 2x - y = 8) $
  
  *解析：* \
  由第一式得 $y = 10 - x$，代入第二式： \
  $2x - (10 - x) = 8$ \
  $3x = 18 arrow.r x = 6$ \
  代回得 $y = 4$。
]

#v(1cm) // 留一點空白給學生操作

#mathbox(title: "學生演練 1", color: rgb("#d40000"))[
  解聯立方程式 $ cases(3x + y = 5, x - y = 3) $
  #v(3cm) // 留白空間
]

== 焦點：幾何圖形預覽
利用 `cetz` 繪圖可以在講義中加入精確圖形（需先安裝套件）。
#rect(width: 100%, height: 100pt, stroke: (dash: "dashed"))[
  [這裡可以放入幾何圖形，例如一個三角形或直角座標系]
]