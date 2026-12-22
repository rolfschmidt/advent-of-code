class Day12 < Helper
  def self.rooms
    @rooms ||= begin
      result = {}
      file_test.split("\n\n\n").each do |room|
        name, recursive, mundane = room.blocks
        name = name.scan(/\"([^"]+)\"/)[0][0]

        result[name] = {
          recursive: recursive.to_map,
          mundane: mundane.to_map,
        }
      end
      result
    end
  end

  def self.expand(map, mode)
    xsize = rooms['T'][:recursive].maxx + 1
    ysize = rooms['T'][:recursive].maxy + 1

    new_map = {}
    (map.miny..map.maxy).each do |my|
      (map.minx..map.maxx).each do |mx|
        pmap = rooms[map[Vector.new(mx, my)]][mode]
        (pmap.miny..pmap.maxy).each do |pmy|
          (pmap.minx..pmap.maxx).each do |pmx|
            raise if !pmap[Vector.new(pmx, pmy)]

            new_map[Vector.new((mx * xsize) + pmx, (my * ysize) + pmy)] = pmap[Vector.new(pmx, pmy)]
          end
        end
      end
    end
    new_map
  end

  def self.part1
    base = rooms['T'][:recursive]
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :recursive)
    # base = expand(base, :mundane)

    # File.write('test.txt', base)
    puts 'done'


    0
  end

  def self.part2
    part1
  end
end

puts Day12.part1
# puts Day12.part2
return

RSpec.describe "Day12" do
  it "does part 1" do
    expect(Day12.part1).to eq(100)
  end

  it "does part 2" do
    expect(Day12.part2).to eq(100)
  end
end
