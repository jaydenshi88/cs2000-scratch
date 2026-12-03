use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

Design a function find-scholars that takes a table of students with "name" and "campus" columns and returns a new table containing only the students whose campus is not "Boston".

fun find-scholars(t :: Table) -> Table:
  doc: "Find students that are not in boston"
  fun is-scholar(r :: Row) -> Boolean:
    get-column(r, "campus") <> "Boston"
  end
  filter-with(t,is-scholar)
  
where:
  students = table: name,campus
    row: "Ajay", "Oakland"
    row: "Jason", "Boston"
    row: "Lauren", "London"
  end
  
 result = table: name, campus
    row: "Ajay", "Oakland"
    row: "Lauren", "London"
  end
  
  find-scholars(student) is result
end

Design a function add-bad-year-column that, given a table with columns for year, costs, and revenues, adds a new column called "bad-year" that contains true if the costs exceed revenues for that year, and false otherwise.
      
      fun add-bad-year-column(t :: Table) -> Table:
        doc: "Adds a new column if cost exceed rev"
        fun bad-year(r :: row) -> Boolean:
          get-column(r,"cost") > get-column(r, "revenues")
        end
        build-column(t,"bad-year",bad-year)
        
        finances = table: year, costs, revenues
    row: 2022, 500, 300
    row: 2023, 200, 400
    row: 2024, 350, 350
  end

  result = table: year, costs, revenues, bad-year
    row: 2022, 500, 300, true
    row: 2023, 200, 400, false
    row: 2024, 350, 350, false
  end

  add-bad-year-column(finances) is result
end

      
Design a function find-drought-risks that takes a table with "region", "rainfall-2023" and "rainfall-2024" columns and returns a new table containing only those regions where rainfall amounts decreased from 2023 to 2024.
      
   
      fun find-drought-risks( t :: Table) -> Table:
        doc: "Returns only regions where rainfall decreased"
        fun is-drought-risks( r :: Row) -> Boolean:
          get-column(r, rainfall-2023) > get-column(r, rainfall-2024)
        end
        filter-with(t,is-drought-risks)
      where:
        regions = table: region, rainfall-2023, rainfall-2024
          row:
          row:
          row:
        end
        result
        
        find-drought-risk(regions) is result
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      fun find-drought-risks(t :: Table) -> Table:
  doc: "Keep only regions whose rainfall decreased from 2023 to 2024"

  fun is-drought-risk(r :: Row) -> Boolean:
    get-column(r, "rainfall-2023") > get-column(r, "rainfall-2024")
  end

  filter-with(t, is-drought-risk)
        
        where:
  regions = table: region, rainfall-2023, rainfall-2024
    row: "North", 30, 20
    row: "South", 15, 25
    row: "East", 40, 40
  end

  result = table: region, rainfall-2023, rainfall-2024
    row: "North", 30, 20
  end

  find-drought-risks(regions) is result
end