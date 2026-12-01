class Day01 < Helper
  def self.part1
    file.lines.tally.sort_by { |_k, v| v }.reverse.to_h.keys[0, 3].map(&:to_i).inject(&:*)
  end

  def self.part2
    file.lines.tally.sort_by { |_k, v| v }.to_h.keys[0, 3].map(&:to_i).inject(&:*)
  end
end

RSpec.describe "Day01" do
  it "does part 1" do
    expect(Day01.part1).to eq(108962172)
  end

  it "does part 2" do
    expect(Day01.part2).to eq(7919340)
  end
end
