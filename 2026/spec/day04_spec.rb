class Day04 < Helper
  def self.sequence_length(string)
    (1..string.size).to_a.each do |len|
      sequence_raw = string[0, len]

      slices = string.chars.each_slice(len).to_a
      first  = slices.shift

      match = slices.all? do |slice|
        slice.each_with_index.all? do |sc, si|
          next true if first[si] == sc
          next true if sc == '?'

          if sc != '?' && first[si] == '?'
            first[si] = sc
            next true
          end

          next false
        end
      end

      next if !match

      return sequence_raw.size
    end

    raise 'fail'
  end

  def self.part1(target: file)
    file.lines.sum do |line|
      sequence_length(line)
    end
  end

  def self.part2
    sequence_length(file.delete("\n"))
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
