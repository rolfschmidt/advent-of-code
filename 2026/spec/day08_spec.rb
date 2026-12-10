class Day08 < Helper
  def self.part1
    check_file = file

    seed = check_file.lines[0].split(': ')[1]
    start = check_file.lines[1].split(': ')[1].to_i
    len = check_file.lines[2].split(': ')[1].to_i

    step = 0
    while seed.size < start + len do
      seed += seed[step..step+step].reverse
      step += 1
    end

    seed[start - 1, len]
  end

  # needed a hint, no math skills
  def self.part2
    check_file = file

    seed  = check_file.lines[0].split(': ')[1]
    start = check_file.lines[1].split(': ')[1].to_i
    start += 100000000000000
    len   = check_file.lines[2].split(': ')[1].to_i

    result = ''
    len.times do |offset|
      pos = start + offset

      while pos > seed.size
        size = seed.size
        step = 0
        while size < pos
          step += 1
          size += step
        end

        pos = step + (size - pos)
      end

      result += seed[pos - 1]
    end

    result
  end
end

RSpec.describe "Day08" do
  it "does part 1" do
    expect(Day08.part1).to eq('mdjtkvmdqwdjwvmd')
  end

  it "does part 2" do
    expect(Day08.part2).to eq('wtkvvwjdqwtkdmvw')
  end
end
