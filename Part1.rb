COLORS = "roygbv"

program = File.read(File.join(__dir__, "input.txt")).strip.downcase.gsub(/[^roygbv]/, "")
pos = 0 # index into the infinite roygbv pattern; starts at 'r'
total = 0

program.each_char do |c|
  target = COLORS.index(c)
  current = pos % 6
  dist = (target - current) % 6
  dist = 6 if dist == 0
  pos += dist
  total += dist
end

puts total
