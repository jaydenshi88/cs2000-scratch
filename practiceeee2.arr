use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

# Design a function list-of-squares that takes a list of numbers, and returns a list where each element is the square of N where N is the element from the list. You must use for each, rather than a built in list function or recursion.
  
fun list-of-squares(numbers :: List<Number>) -> List<Number> block:
  doc:""
  
  var result = [list: ]
  
  for each(n from numbers):
    result := result + [list: n * n]
  end
  result
  
  where:
  list-of-squares([list: ]) is [list: ]
  list-of-squares([list: 5, 6]) is [list: 25, 36]
  list-of-squares([list: -1, 0, 1]) is [list: 1, 0, 1]
end

#Design a function has-positive that takes a list of numbers, and returns true if at least one number in the list is positive, false if none are. You must use for each, rather than a built in list function or recursion.
      
      fun has-positive(lst :: List<Number>) -> Boolean block:
        doc: ""
        
        var found = false
        
        for each(n from lst):
          when n > 0:
      found := true
    end
  end
  found
        
        where:
  has-positive([list: ]) is false
  has-positive([list: 0]) is false
  has-positive([list: -1, -2, -3]) is false
  has-positive([list: -3, 5, -1]) is true
  has-positive([list: 0.5]) is true
  has-positive([list: 1, 2, 3]) is true
end


# Design a function all-increasing that takes a list of numbers, and returns true if each number is greater than the preceding number, false otherwise. It should return true for the empty list. You must use for each, rather than a built in list function or recursion.

fun all-increasing(lst :: List<Number>) -> Boolean block:
  doc: "Returns true if each number is greater than the one before it; true for the empty list"
  var result = true
  var first = true
  var prev = 0
  for each(n from lst) block:
    when not(first) and (n <= prev):
      result := false
    end
    first := false
    prev := n
  end
  result
where:
  all-increasing([list: ]) is true
  all-increasing([list: 5]) is true
  all-increasing([list: 1, 2, 3]) is true
  all-increasing([list: -3, 0, 4.5]) is true
  all-increasing([list: 1, 3, 2]) is false
  all-increasing([list: 1, 1, 2]) is false
  all-increasing([list: 3, 2, 1]) is false
end

# Design a function list-of-squares that takes a list of numbers, and returns a list where each element is the square of N where N is the element from the list. You must use for each, rather than a built in list function or recursion.

fun list-of-squares(numbers :: Numbers<List>) -> Numbers<List> block:
  doc:""
  
  var result = [List:  ]
  
  for each(n from numbers)
    result := result + [list: n * n]
  end
  result
  
where:
  list-of-squares[list:  ] is [list:  ]
  list-of-squares([list; 5 , 6]) is [list:25,35]    
end


#Design a function has-positive that takes a list of numbers, and returns true if at least one number in the list is positive, false if none are. You must use for each, rather than a built in list function or recursion.

fun has-positive(lst :: Numbers<List>) -> Boolean block:
  doc:""
  
  var found = true
  
  for each(n from lst)
    when n > 0:
      found := true
    end
  end 
  found
  
end
  
  
  # Design a function list-of-squares that takes a list of numbers, and returns a list where each element is the square of N where N is the element from the list. You must use for each, rather than a built in list function or recursion.
  
fun list-of-squares(Number :: List<Number>) -> List<Number> block:
  doc: ""
  
  var result = [list:  ]
  
  for each(n from Number)
    result := result + [list: n*n]
  end
  result

where:
  list-of-squares([list: 2,5]) is list: 4,25
end

#Design a function has-positive that takes a list of numbers, and returns true if at least one number in the list is positive, false if none are. You must use for each, rather than a built in list function or recursion.

fun has-positive(lst :: List<Number>) -> Boolean block:
  doc:""
  
  var found = true
  
  for each(n from lst)
    when n>0:
      found := true
    end
  end
  found
where:
  
end


# Design a function all-increasing that takes a list of numbers, and returns true if each number is greater than the preceding number, false otherwise. It should return true for the empty list. You must use for each, rather than a built in list function or recursion.

fun all-increasing(lst :: List<Number>) -> Boolean block:
  doc:""
  
  var before = 0
  var first = true
  var result = true
  
  for each(n from lst)
    when not(first) and (n <= before)
      result :=false
    end
    first := false
    before := n
