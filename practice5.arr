use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

#|
   problem 1:
   Using recursion, design a function cap-scores that
   takes a list of test scores and returns a new list
   where any score above 100 is replaced with 100. All
   other scores stay the same
|#

fun cap-score( lon :: List<Number>) -> List<Number>:
  doc: "Replace any score avobe 100 with 100"
  
  cases(List) lon:
    | empty => empty
    | link(first,rest) =>
      if first > 100:
        link(100, cap-score(rest))
      else:
        link(first, cap-score(rest))
      end
  end
where:
  cap-score([list: ]) is [list: ]
  cap-score([list: 95, 100, 105, 120]) is [list: 95, 100, 100, 100]
end

#|
   problem 2:
   Using recursion, design a function over-time that takes
   a list of durations (in seconds) and a time limit (in
   seconds), and returns the sum of all durations that are
   longer than the time limit.
|#

fun over-time( lon :: List<Number>, limit :: Number) -> Number:
  doc: " Return the sum of all the durations that are longer than the limit"
  
  cases(List) lon:
    | empty => 0
    | link(first,rest) =>
      if first > limit:
        (first + over-time(rest, limit))
      else:
        (over-time(rest, limit))
      end
  end
  
where:
over-time([list: ], 60) is 0
over-time([list: 90, 30, 120], 60) is 210
over-time([list: 60, 61], 60) is 61
end

#|
   problem 3:
   Using recursion, design a function count-in-zone that
   takes a list of heart rates, a low limit, and a high
   limit, and returns how many heart rates fall within the
   zone (greater than the low and less than the high)
|# 

fun count-in-zone(lon :: List<Number>, lowlim :: Number, highlim :: Number) -> Number:
  doc: "Returns heart rates that fall whtin the zone"
  
  cases(List) lon:
    | empty => 0
    | link(first, rest) =>
      if (first > lowlim) and (first < highlim):
        1 + count-in-zone(rest, lowlim, highlim)
          else:
        count-in-zone(rest, lowlim, highlim)
      end
  end
  
where:
  count-in-zone([list: 50, 60 , 80], 50, 80) is 1
end
      