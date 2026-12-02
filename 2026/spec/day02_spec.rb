class Day02 < Helper
  def self.text
    'roygbv'
  end

  def self.dist(pos, nc)
    steps = 1
    loop do
      break if text[(pos + steps) % text.size] == nc

      steps += 1
    end
    steps
  end

  def self.part1(input: file)
    pos = 0
    input.chars.each_with_index do |nc, ni|
      pos += dist(pos, nc)
    end
    pos
  end

  def self.part2(input: file)
    pos   = 0
    input = input.chars

    while input.size > 0
      input = input.sort_by {|nc| -dist(pos, nc) }
      nc = input.shift

      pos += dist(pos, nc)
    end

    pos
  end
end

RSpec.describe "Day02" do
  it "does part 1" do
    expect(Day02.part1).to eq(3790)
  end

  it "does part 2" do
    expect(Day02.part2).to eq(6409) # 6403 1606 6408
  end
end
