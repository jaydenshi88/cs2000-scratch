use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")
fun choose-outfit(temp-in-F :: Number) -> String:
  doc: "determines appropriate head gear, with above 80F a sun hat, below nothing"
  conditional1 = temp >= 55
  spy:
    temp,
    condition1
  if temp >= 55:
    "no hat"
  else if temp >= 80:
    "sun hat"
  else:
    "win hat"
  end
where:
  choose-hat(50) is "no hat"
  choose-hat(85) is "sun hat"
  choose-hat(80) is "sun hat"
end

