class Day04 < Helper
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
