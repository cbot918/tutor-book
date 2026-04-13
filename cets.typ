#import "@preview/cetz:0.2.2": canvas, draw

#canvas({
  import draw: *
  
  // 1. 畫數線主體 (左右帶箭頭)
  line((-5, 0), (5, 0), mark: (start: ">", end: ">"), stroke: 0.8pt)
  
  // 2. 畫刻度與數字 (-4 到 4)
  for i in range(-4, 5) {
    let x = i
    // 畫小刻度線
    line((x, -0.1), (x, 0.1), stroke: 0.5pt)
    // 標註數字 (y 稍微往下偏一點)
    content((x, -0.4), [#i])
  }
  
  // 3. 標示特定點 A 和 B
  let pos_A = -2
  let pos_B = 3.5
  
  // 標示 A 點 (-2)
  circle((pos_A, 0), radius: 0.08, fill: blue, stroke: none)
  content((pos_A, 0.4), [ $A(-2)$ ], text: (fill: blue))
  
  // 標示 B 點 (3.5)
  circle((pos_B, 0), radius: 0.08, fill: red, stroke: none)
  content((pos_B, 0.4), [ $B(3.5)$ ], text: (fill: red))
})