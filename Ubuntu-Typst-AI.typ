// 設定頁面比例為 16:9
#set page(paper: "presentation-16-9", margin: 2cm)
#set text(font: "Noto Sans CJK TC", size: 25pt)

// 定義簡單的標題樣式
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  set align(center + horizon)
  text(fill: blue, size: 40pt)[#it.body]
}

#show heading.where(level: 2): it => {
  v(1em)
  text(fill: navy)[#it.body]
  v(0.5em)
}

= Ubu x Typst x AI 做排版編輯的奇幻旅程

== 演講大綱
- 前言：為什麼選擇 Ubuntu 和 Typst？
- 第一部分：環境配置
- 第二部分：講義自動化
- 第三部分：CeTZ 繪圖實戰
- 第四部分：Geogebra 繪圖
- vscode 及 extensions (excel, typst, preview)
- AI 加速
- 1
== 數學公式
$ E = m c^2 $
$ sum_{i=1}^n i = (n(n+1)) / 2 $