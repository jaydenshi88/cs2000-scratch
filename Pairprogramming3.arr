use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")
data Prep:
| ready
| task(action :: String, minutes :: Number, rest :: Prep)
end
data Dish:
| ingredient(name :: String, prep :: Prep)
| combine(step :: String, minutes :: Number, part-a :: Dish, part-b :: Dish)
end
tortillas = ingredient("tortillas", task("warm", 2, ready))
beans = ingredient("black beans", task("rinse", 1, task("heat", 6, ready)))
tomato = ingredient("tomato", task("wash", 1, task("dice", 4, ready)))
onion = ingredient("onion", task("peel", 1, task("dice", 3, ready)))
cilantro = ingredient("cilantro", task("wash", 1, task("chop", 2, ready)))
salsa = combine("stir", 2, combine("toss", 1, tomato, onion), cilantro)
filling = combine("fill", 3, tortillas, beans)
tacos = combine("top", 1, filling, salsa)

#Design and implement `prep-minutes`, which takes a list of prep tasks and returns how many minutes they take in all.
#Example behavior:
# `ready` → `0`
# `task("warm", 2, ready)` → `2`
# `task("wash", 1, task("dice", 4, ready))` → `5`

fun prep-minutes( r :: Prep ) -> Number:
  doc: " Return how many minutes it takes to prep"
  cases(Prep) r:
    | ready => 0
    | task(action, minutes, rest) => minutes + prep-minutes(rest)
  end
where:
  prep-minutes(ready) is 0
  prep-minutes(task("warm", 2, ready)) is 2
  prep-minutes(task("wash", 1, task("dice", 4, ready))) is 5
end
  
  
# Part 2: Cooking alone
# A cook working alone does every prep task and every step, one at a time.
# Design and implement `solo-minutes`, which takes a dish and returns how many minutes one cook needs to make it.
# Example behavior:
# `tomato` → `5`
# `filling` → `12`
# `salsa` → `15`
# `tacos` → `28`

fun solo-minutes( d :: Dish) -> Number:
  doc:" Returns how long it takes to cook by one cook"
  cases(Dish) d:
    | ingredient(name, prep) => prep-minutes(prep)
    | combine(step, minutes, part-a, part-b) => minutes + solo-minutes(part-a) + solo-minutes(part-b)
  end
where:
  solo-minutes(tomato) is 5
  solo-minutes(filling) is 12
  solo-minutes(salsa) is 15
  solo-minutes(tacos) is 28
end
 
# Part 3: Cooking with helpers
# With enough helpers, different parts of a dish are made at the same time. Each ingredient's prep tasks are still done one after another, but a step can start as soon as both of its parts are ready.
# Design and implement `crew-minutes`, which takes a dish and returns how many minutes it takes to make with enough helpers.
# Example behavior:
# `tomato` → `5`
# `filling` → `10`
# `salsa` → `8`
# `tacos` → `11`

fun crew-minutes( d :: Dish) -> Number:
  doc:" Returns how many minutes it takes to cook with helpers"
  cases(Dish) d:
    | ingredient(name, prep) => prep-minutes(prep)
    | combine(step, minutes, part-a, part-b) => minutes + num-max(crew-minutes(part-a), crew-minutes(part-b))
  end
where:
  crew-minutes(tomato) is 5
  crew-minutes(filling) is 10
  crew-minutes(salsa) is 8
  crew-minutes(tacos) is 11
end


# Part 4: Prep report
# Design and implement `prep-report`, which takes a dish and returns a one-line `String` saying how many minutes it takes alone and with helpers. You can turn a Number into a String with `num-to-string`.
# Example behavior:
# `tacos` → `"Alone: 28 min, with helpers: 11 min"`
# `salsa` → `"Alone: 15 min, with helpers: 8 min"`
# `tortillas` → `"Alone: 2 min, with helpers: 2 min"`

fun prep-report( d :: Dish) -> String:
  doc:" Returns how many minutes to cook alone or with helpers"
  
  "Alone: " + num-to-string(solo-minutes(d)) + " min, with helpers: " + num-to-string(crew-minutes(d)) + " min"
where:
  prep-report(tacos) is "Alone: 28 min, with helpers: 11 min"
  prep-report(salsa) is "Alone: 15 min, with helpers: 8 min"
  prep-report(tortillas) is "Alone: 2 min, with helpers: 2 min"
end
