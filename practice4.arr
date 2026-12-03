use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

# Sample question: Using recursion, design a function make-positive that takes a list of numbers and returns a new list where each number is replaced by its absolute value.

fun make-positive(lon :: List<Number>) -> List<Number>:
  doc: "take the absolute value of each number in the list"
  
  cases (List) lon:
    | empty => empty
    | link(first, rest) =>
      if first > 0:
        link(first, make-positive(rest))
      else:
        link(0 - first, make-positive(rest))
      end        
  end
where:
  make-positive([list: ]) is [list: ]
  make-positive([list: -1, 0, 2]) is [list: 1, 0, 2]
end


#Using recursion, design a function count-warm that takes a list of numbers and returns a count of numbers greater than 70.

fun count-warm(lon :: List<Number>) -> List<Number>:
  doc: ""
  
  cases (List) lon:
    | empty => 0
    | link(first, rest) =>
      if first > 70:
        1 + count-warm(rest)
      else:
        count-warm(rest)
      end
  end
where:
  count-warm([list: ]) is 0
  count-warm([list: 75, 80, 90]) is 3
  count-warm([list: 50, 60, 65]) is 0
  count-warm([list: 70, 71, 40, 85]) is 2
end

# Using recursion, design a function build-string that takes a list of strings and returns a single large string containing the original strings concatenated together in order.

fun build-string(lon :: List<String>) -> List<String>:
  doc:""
  
  cases (List) lon:
    | empty => ""
    | link(first, rest) => first + build-string(rest)
  end
  
end



# Sample question: Using recursion, design a function make-positive that takes a list of numbers and returns a new list where each number is replaced by its absolute value.

fun make-positive(lon :: List<Number>) -> List<Number>:
  doc:""
  
  cases(List) lon:
    | empty => empty
    | link(first, rest) =>
      if first > 0:
        link(first, make-positive(rest))
      else:
        link(0 - first, make-positive(rest))
      end
  end
  
#Using recursion, design a function count-warm that takes a list of numbers and returns a count of numbers greater than 70.
  
  fun count-warm(lon :: List<Number>) -> List<Number>:
    doc:""
    
    cases(List) lon:
      | empty => 0
      | link(first, rest) =>
        if first > 70:
          1 + count-warm(rest)
        else:
          count-warm(rest)
        end
    end
   
where:
  count-warm([list: ]) is 0
  count-warm([list: 75, 80, 90]) is 3
  count-warm([list: 50, 60, 65]) is 0
  count-warm([list: 70, 71, 40, 85]) is 2
end
          

# Using recursion, design a function build-string that takes a list of strings and returns a single large string containing the original strings concatenated together in order.

  fun build-string(los :: List<String>) -> String:
    doc:""
    
    cases(List) los:
      | empty => ""
      | link(first, rest) =>
        first + build-string(rest)
    end
    
  where:
    build-string([list: ]) is ""
  build-string([list: "hello"]) is "hello"
  build-string([list: "a", "b", "c"]) is "abc"
  build-string([list: "Go ", "", "Huskies"]) is "Go Huskies"
end

  
end

#  Using recursion, design a function cap-scores that takes a list of test scores and returns a new listwhere any score above 100 is replaced with 100. 
# All other scores stay the same

fun cap-score(lon :: List<Number>) -> List<Number>:
  doc:""
  
  cases(List) lon:
    | empty => 0
    | link(first, rest) =>
      if first > 100:
        link(100, cap-score(rest))
      else:
        link(first, cap-socre(rest))
      end
  end    
      
      #|
   problem 2:
   Using recursion, design a function over-time that takes
   a list of durations (in seconds) and a time limit (in
   seconds), and returns the sum of all durations that are
   longer than the time limit.
|#
  
  fun over-time( duration :: List<Number>, limit :: Number) -> Number:
    doc:""
    
    cases(List) duration:
      |  empty => 0
      | link(first, rest) =>
        if first > limit:
          first+ overtime(rest, limit)
        else:
          over-time(rest, limit)
        end
    end
    
  #|
   problem 3:
   Using recursion, design a function count-in-zone that
   takes a list of heart rates, a low limit, and a high
   limit, and returns how many heart rates fall within the
   zone (greater than the low and less than the high)
|# 

    fun count-in-zone( rate :: List<Number>, lowlim :: Number, highlim :: Number) -> Number:
      doc:""
      
      cases(List) rate:
        | empty => 0
        | link (first, rest) =>
          if (first > lowlim) and (first < highlim):
            1 + count-in-zone(rest, lowlim, highlim)
          else:
            count-in-zone(rest, lowlim, highlim)
          end
      end
        
       