def substrings(text, dictionary)
  clean_text = text.downcase.gsub(/[^a-z\s]/, "")
  words = clean_text.split
  result = Hash.new(0)

  dictionary.each do |substring|
    substring_down = substring.downcase
    words.each do |word|
      count = word.scan(substring_down).length
      result[substring_down] += count if count > 0
    end
  end

  result
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

puts substrings("below", dictionary)
puts substrings("Howdy partner, sit down! How's it going?", dictionary)
