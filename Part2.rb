COLORS = "roygbv"

program = File.read(File.join(__dir__, "input.txt")).strip.downcase.gsub(/[^roygbv]/, "")
counts = Hash.new(0)
program.each_char { |c| counts[c] += 1 }

pos = 0
total = 0

program.length.times do
  best_color = nil
  best_dist = -1

  counts.each do |c, cnt|
    next if cnt == 0
    target = COLORS.index(c)
    dist = (target - pos % 6) % 6
    dist = 6 if dist == 0
    if dist > best_dist
      best_dist = dist
      best_color = c
    end
  end

  counts[best_color] -= 1
  pos += best_dist
  total += best_dist
end

puts total
