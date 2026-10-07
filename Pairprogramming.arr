use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

fun level-label(n :: Number) -> String:
  doc: "Return level based on percent"
  if n >= 81:
    "full"
  else if n >= 21:
    "ok"
  else if n >= 1:
    "low"
  else: 
    "empty"
  end
  
where:
  level-label(0) is "empty"
  level-label(1) is "low"
  level-label(20) is "low"
  level-label(21) is "ok"
  level-label(80) is "ok" 
  level-label(81) is "full"
  level-label(100) is "full"
end
    
fun bar-color(n :: Number) -> String:
  doc: "Return red, gold, and green based on percent"
  if level-label(n) == "full":
    "green"
  else if level-label(n) == "ok":
    "gold"
  else if level-label(n) == "low":
    "red"
  else:
    "red"
  end
where:
  bar-color(0) is "red"
  bar-color(15) is "red"
  bar-color(50) is "gold"
  bar-color(90) is "green"
end


fun charge-bar(n :: Number) -> Image:
  doc: "Return an image based on the charge percent"
  if n == 0:
    empty-image
  else:
    rectangle(n, 30, "solid", bar-color(n))
  end
end

fun battery-icon(n :: Number, charging :: Boolean) -> Image:
  doc: "Return a charge bar based on if it is charging or not"
  bar = overlay-align("left", "middle",rectangle(100, 30, "outline", "white"),
    rectangle(n, 30, "solid", bar-color(n)))
  bar1 = overlay(text(num-to-string(n), 30, "olive"),bar)
  if charging == true:
    overlay(triangle(10, "solid", "yellow"),bar1)
  else: 
    bar1
  end
end
    
  

