class Day04 < Helper
  def self.sequence_length(string)
    (1..string.size).find do |len|
      sequence_raw = string[0, len]

      first  = slices.shift
      slices = string.chars.each_slice(len)
      next if slices.any? do |slice|
        slice.each_with_index.any? do |sc, si|
          next false if first[si] == sc
          next false if sc == '?'

          if sc != '?' && first[si] == '?'
            first[si] = sc
            next false
          end

          next true
        end
      end

      sequence_raw.size
    end
  end

  def self.part1(target: file)
    file.lines.sum(&:shortest_sequence_length)
  end

  def self.part2
    file.delete("\n").shortest_sequence_length
  end
end

RSpec.describe "Day04" do
  it "does part 1" do
    expect(Day04.part1).to eq(7904)
  end

  it "does part 2" do
    expect(Day04.part2).to eq(1613)
  end
end
