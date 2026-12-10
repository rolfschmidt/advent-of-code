class Day03 < Helper
  def self.trees
    file.to_map.select_value('#')
  end

  def self.part1
    trees.squares.count
  end

  # needed a hint, props to AI
  def self.part2
    trees.squares(rotate: true).count
  end
end

RSpec.describe "Day03" do
  it "does part 1" do
    expect(Day03.part1).to eq(349)
  end

  it "does part 2" do
    expect(Day03.part2).to eq(1862)
  end
end
