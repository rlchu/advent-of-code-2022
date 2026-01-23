module Day04
  class << self

    def part1(pairs)
      pairs.count do |pair|
        p1, p2 = pair.split(",").map { _1.split("-").map(&:to_i) }
        r1 = p1[0]..p1[1]
        r2 = p2[0]..p2[1]

        # One range fully contains the other
        (r1.cover?(r2.begin) && r1.cover?(r2.end)) ||
        (r2.cover?(r1.begin) && r2.cover?(r1.end))
      end
    end

    def part2(pairs)
      pairs.count do |pair|
        p1, p2 = pair.split(",").map { _1.split("-").map(&:to_i) }
        r1 = p1[0]..p1[1]
        r2 = p2[0]..p2[1]

        # Ranges overlap at all
        r1.cover?(r2.begin) || r1.cover?(r2.end) ||
        r2.cover?(r1.begin) || r2.cover?(r1.end)
      end
    end
  end
end

