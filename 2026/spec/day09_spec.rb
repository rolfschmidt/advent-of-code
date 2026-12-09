class Day09 < Helper
  def self.print_value(key)
    {
      '|' => 2,
      '-' => 3,
      'F' => 5,
      '7' => 7,
      'L' => 11,
      'J' => 13,
      '#' => 0,
      '.' => 0,
    }[key] || 1
  end

  def self.total(map)
    map.keys.sum do |pos|
      (1 + (pos.x * 1000) + (pos.y * 1)) * print_value(map[pos])
    end
  end

  def self.directs
    @directs ||= {
      'F' => [DIR_DOWN, DIR_RIGHT],
      'L' => [DIR_UP, DIR_RIGHT],
      '-' => [DIR_LEFT, DIR_RIGHT],
      '|' => [DIR_UP, DIR_DOWN],
      '7' => [DIR_LEFT, DIR_DOWN],
      'J' => [DIR_UP, DIR_LEFT],
    }
  end

  def self.find_direct(map, pos)
    return if map[pos] != '.'

    directs.each do |char, dirs|
      next if dirs.any? do |dir|
        pos_char = map[pos + dir]
        !directs[pos_char] || directs[pos_char].exclude?(DIRS_OPPOSITE[dir])
      end

      return char
    end

    nil
  end

  def self.part1
    map = file.to_map

    check = map.select_value('.').keys
    while_stable do
      check.clone.each do |pos|
        left_open  = ['.', 'F', 'L', '-'].include?(map[pos + DIR_LEFT])
        right_open = ['.', '7', 'J', '-'].include?(map[pos + DIR_RIGHT])
        up_open    = ['.', 'F', '|', '7'].include?(map[pos + DIR_UP])
        down_open  = ['.', '|', 'J', 'L'].include?(map[pos + DIR_DOWN])

        direct_char = find_direct(map, pos)
        if direct_char
          map[pos] = direct_char
          check -= [pos]
          stable
          next
        end

        free_dirs = left_open.to_i + right_open.to_i + up_open.to_i + down_open.to_i
        if free_dirs == 2
          if left_open && right_open
            map[pos] = '-'
          elsif up_open && down_open
            map[pos] = '|'
          elsif left_open && up_open
            map[pos] = 'J'
          elsif left_open && down_open
            map[pos] = '7'
          elsif right_open && up_open
            map[pos] = 'L'
          elsif right_open && down_open
            map[pos] = 'F'
          end

          check -= [pos]
          stable
          next
        end
      end
    end

    total(map)
  end

  def self.part2
    part1
  end
end

puts Day09.part1
# puts Day09.part2
return

RSpec.describe "Day09" do
  it "does part 1" do
    expect(Day09.part1).to eq(8126432078)
  end

  it "does part 2" do
    expect(Day09.part2).to eq(100)
  end
end
