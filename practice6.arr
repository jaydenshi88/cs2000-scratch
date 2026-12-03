use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

# Design a function count-internal-nodes that, given the BinTree data definition below, takes a BinTree and returns the total number of internal nodes (non-leaf nodes) in the tree

fun count-internal-nodes(tree :: BinTree) -> Number:
  doc: "counts the number of nodes that are not leafs"
  cases (BinTree) tree:
    | leaf(val) => 0
    | node(left, right) => 1 + count-internal-nodes(left) + count-internal-nodes(right)
  end
where:
  tree = node(node(leaf(0), leaf(0)), node(node(leaf(0), leaf(0)), leaf(0)))
  count-internal-nodes(tree) is 4
  count-internal-nodes(leaf(1)) is 0
end

fun count-internal-nodes(tree :: BinTree) -> Number:
  doc: "counts the number of nodes that are not leafs"
  cases (BinTree) tree:
    | leaf(val) => 0
    | node(left, right) => 1 + count-internal-nodes(left) + count-internal-nodes(right)
  end
# Design a function count-trues that, given the BinTree data definition below, takes a BinTree and returns the total number of trues in the tree

  data BinTree<a>:
  | leaf(val :: a)
  | node(left :: BinTree<a>, right :: BinTree<a>)
end
  
  fun count-trues(tree :: BinTree<Boolean>) -> Number:
    doc:""
    cases (BinTree) tree:
      | leaf(val) =>
        if val:
          1
        else:
          0
        end
      | node(left,right) => count-trues(left) + count-trues(right)
    end
    
    # Design a function halve-evens that, given the BinTree data definition below, takes a BinTree and returns a new tree where all even leaves are divided by 2
    
    fun halve-evens(tree :: BinTree<Number>) -> BinTree<Number>:
      doc:""
      cases (BinTree) tree:
        | leaf(val) =>
          if num-modulo(val,2) ==0:
            leaf(val/2)
          else:
            leaf(val)
          end
        | node(left, right) => node(halve-even(left), halve-evens(right))
      end
      
# Design a function count-internal-nodes that, given the BinTree data definition below, takes a BinTree and returns the total number of internal nodes (non-leaf nodes) in the tree

      fun count-internal-nodes( tree :: BinTree) -> Number:
        doc:""
        cases(BinTree) tree:
          | leaf(val) => 0
          | node(left,right) => 1+ count-internal-nodes(left) + count-internal-nodes(right)
        end
        end
    end
  end
# Design a function count-trues that, given the BinTree data definition below, takes a BinTree and returns the total number of trues in the tree

  fun count-trues( tree :: BinTree<Boolean>) -> Number:
    doc:""
    cases(BinTree) tree:
      | leaf(val) =>
        if val:
          1
        else:
          0
        end
      | node(left,right) => count-trues(left) + count-trues(right)
    end
  end
  
   # Design a function halve-evens that, given the BinTree data definition below, takes a BinTree and returns a new tree where all even leaves are divided by 2
    
  fun halve-evens( tree :: BinTree<Number>) -> BinTree<Number>:
    doc::
    cases(BinTree) tree:
      | leaf(val) =>
        if num-mod(val,2) == 0:
          leaf(val,2)
        else:
          leaf(val)
        end
      | node(left,right) => node(halve-evens(left), halve-evens(right))
    end
  end
  
  
  # Design a function count-internal-nodes that, given the BinTree data definition below, takes a BinTree and returns the total number of internal nodes (non-leaf nodes) in the tree
  
  fun count-internal-nodes( tree :: BinTree) -> Number:
    doc:""
    cases(BinTree) tree:
      | leaf(val) => 0
      | node(left,right) => 1 + count-internal-nodes(left) + count-internal-nodes(right)
    end
  end
end

# Design a function count-trues that, given the BinTree data definition below, takes a BinTree and returns the total number of trues in the tree

fun count-trues( tree :: BinTree<Boolean>) -> Number:
  doc:""
  cases(BinTree) tree:
    | leaf(val) =>
      if val:
        1
      else:
        0
      end
    | node(left,right) => count-trues(left) + count-trues(right)
  end
end

 # Design a function halve-evens that, given the BinTree data definition below, takes a BinTree and returns a new tree where all even leaves are divided by 2
    
fun halve-evens( tree :: BinTree<Number>) -> BinTree<Number>:
  doc:""
  cases(BinTree) tree:
    | leaf(val) =>
      if num-modu(val/2) == 0:
        leaf(val/2)
      else:
        leaf(val)
      end
    | node(left,right) => node(halve-evens(left), halve-evens(right))
  end
end

      end