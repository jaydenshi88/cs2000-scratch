use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")
import lists as L

fun walk-price(time :: Number) -> Number:
  doc: "Price based on how long the walk was"
  if (time <= 30):
    15
  else if (time >= 31) and (time <= 60):
    25
  else:
    35
  end
where:
  walk-price(10) is 15
  walk-price(30) is 15
  walk-price(31) is 25
  walk-price(60) is 25
  walk-price(61) is 35
  walk-price(90) is 35
end

fun walk-prices(log :: List<Number>) -> List<Number>:
  doc:"Gives prices based on the log"
  L.map(walk-price, log)
  
  where:
  walk-prices([list: 30, 45, 90]) is [list: 15, 25, 35]
  walk-prices([list: 60]) is [list: 25]
  walk-prices([list: ]) is [list: ]
end

fun bill(log :: List<Number>) -> Number block:
  doc: "Returns how much client owns based on walk log"
  var walks = 0
  var total = 0
  
  for each(walk from log) block:
    walks := walks + 1
    if 0 == num-modulo(walks, 5):
      total := total
    else:
      total := total + walk-price(walk)
    end
  end 
  total
    
where:
  bill([list: ]) is 0
  bill([list: 30]) is 15
  bill([list: 30, 45, 90, 20, 60]) is 90
  bill([list: 20, 20, 20, 20, 20, 20]) is 75
  bill([list: 20, 40, 70, 20, 40, 70, 20, 40, 70, 20]) is 200
end



september = table: date :: String, minutes :: Number
row: "Sep 2", 30
row: "Sep 4", 75
row: "Sep 6", 45
row: "Sep 9", 20
row: "Sep 11", 90
row: "Sep 13", 60
end

fun client-statement(walk-table :: Table) -> String:
  doc: "Return the price and how many walks are long walks"
  minutes = get-column(walk-table, "minutes")
  L.length(minutes)
  L.filter(long-walks,minutes)
  bill(minutes)
  fun long-walks(long :: Number) -> Boolean:
    if (walk-price(long)) >= 35: 
      true
    else:
      false
end
  end

