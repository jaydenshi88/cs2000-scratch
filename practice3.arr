use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

# Sample question: Design a data definition for Beverage that can be either coffee with number of shots of espresso, or tea with name and brew-time in minutes. Then, write a function is-strong that returns true if the beverage is a coffee with more than 2 shots, or a tea brewed for more than 5 minutes.

data Beverage:
  | coffee(shots :: Number)
  | tea(name :: String, brew-time :: Number)
end

fun is-strong(b :: Beverage) -> Boolean:
  doc: "determeisn"
  cases (Beverage) b:
    | coffee(shots) => shots > 2
    | tea(name, brew-time) => brew-time > 5
  end

where:
  regular = coffee(1)
  strong = coffee(3)
  weak-tea = tea("Green Tea", 4)
  strong-tea = tea("Black Tea", 6)
  
  is-strong(regular) is false
  is-strong(strong-coffee) is true
  is-strong(weak-tea) is false
  is-strong(strong-tea) is true
end

# Design a data definition for Restaurant that can be either yahoo with name and stars, or health-score with name and score. Then, write a function is-reputable that returns true if the resturant is a yahoo with at least 4 stars, or a health-score with score at least 85.

data Restaurant:
  | yahoo(name :: String, stars :: Number)
  | health-score(Name :: String, score :: Number)
end

fun is-reputable(r :: Resturant) -> Boolean:
  doc:""
  cases (Resturant) r:
    | yahoo(name, stars) => stars >= 4
    | health-score(name, score) => score >= 85
  end
  
where:
  high-star = yahoo("Joe's Pizza", 4)
  low-star = yahoo("Joe's Shops", 3)
  high-score = health-score("Chase's Pizza", 88)
  low-score = health-score("Tanner's Pizza", 83)
  
  is-reputable(high-star) is true
  is-reputable(low-star) is false
  is-reputable(high-score) is true
  is-reputable(low-score) is false
end

# Design a data definition for Book that can be either rating with title, stars, and num-reviews, or sales-ranking with title and position. Then, write a function is-popular that returns true if the book is a rating with num-reviews of at least 500, or a sales-ranking with position less than 500.

data Book:
  | rating(title :: String, stars :: Number, num-reviews :: Number)
  | sales-ranking(title :: String, position :: Number)
end

fun is-popular(b :: Book) -> Boolean:
  doc:""
  cases (Book) b:
    | rating(title, stars, num-reviews) => num-reviews >= 500
    | sales-ranking(title, position) => position < 500
  end
  
where:
  high-num-review = rating("Billibilli", 5, 500)
  low-num-review = rating("Billibillis", 3, 200)
  high-sales = sales-ranking("John", 400)
  low-sales = sales-ranking("pron", 600)
  
  is-popular(high-num-review) is true
  is-popular(low-num-review) is false
  is-popular(high-sales) is true
  is-popular(low-sales) is false
end


# Sample question: Design a data definition for Beverage that can be either coffee with number of shots of espresso, or tea with name and brew-time in minutes. Then, write a function is-strong that returns true if the beverage is a coffee with more than 2 shots, or a tea brewed for more than 5 minutes.

data Beverage:
  | coffee( shots :: Number)
  | tea( name :: String, brew-time :: Number)
end

fun is-strong(b :: Beverage) -> Boolean:
  doc:""
  cases (Beverage) b:
    | coffee(shots) => shots > 2
    | tea(name, brew-time) => brew-time > 5
  end
  
where:
  strongcoffee = coffee(3)
  weakcoffee = coffee(2)
  strongtea = tea("Jasmine Tea", 6)
  weaktea = tea("Black Tea", 4)
  
  is-strong(strongcoffee) is true
  is-strong(weakcoffee) is false
  is-strong(strongtea) is true
  is-strong(weaktea) is false
end



# Design a data definition for Restaurant that can be either yahoo with name and stars, or health-score with name and score. Then, write a function is-reputable that returns true if the resturant is a yahoo with at least 4 stars, or a health-score with score at least 85.

data Restaurant:
  | yahoo( name :: String, stars :: Number)
  | health-score( name :: String, score :: Number)
end

fun is-reputable( r :: Restaurant) -> Boolean:
  doc:"Returns true if a resturant has at least 4 stars or health score of at least 85"
  cases (Restaurant) r:
    | yahoo(name, stars) => stars >= 4
    | health-score(name,score) => score >= 85
  end
  
  
where:
  goodyahoo = yahoo("John Pizza",4)
  badyahoo = yahoo("Jake Pizza",3)
  goodhealth = health-score("Johnny Pizza", 85)
  badhealth = health-score("Jakey Pizza", 82)
  
  is-reputable(goodyahoo) is true
  is-reputable(badyahoo) is false
  is-reputable(goodhealth) is true
  is-reputable(badhealth) is false
end

# Design a data definition for Book that can be either rating with title, stars, and num-reviews, or sales-ranking with title and position. Then, write a function is-popular that returns true if the book is a rating with num-reviews of at least 500, or a sales-ranking with position less than 500.

data Book:
  | rating( title :: String, stars :: Number, num-reviews :: Number)
  | sales-ranking( title :: String, position :: Number)
end

fun is-popular(b :: Book) -> Boolean:
  doc:"returns true if num-review is at least 500 or sales ranking of a position less than 500"
  cases (Book) b:
    | rating(title, stars, num-reviews) => num-reviews >= 500
    | sales-ranking(title, position) => position < 500
  end
  
where: 
  goodreview = rating("jojs",5,500)
  badreview = rating("ojs",3,480)
  goodsale = sales-ranking("wasd", 499)
  badsale = sales-ranking("wasda", 500)
  
  is-popular(goodreview) is true
  is-popular(badreview) is false
  is-popular(goodsale) is true
  is-popular(badsale) is false
end
