# frozen_string_literal: true

module Day03
  class << self
    PRIORITY_ORDER = " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ".split("")
    PRIORITY_MAP = PRIORITY_ORDER.each_with_index.to_h.freeze

    def part1(rucksacks)
      rucksacks.map do
        priority = divide_into_compartments(_1.chars).inject(:&).first
        PRIORITY_MAP[priority]
      end.sum
    end

    def part2(rucksacks)
      rucksacks.each_slice(3).map do |group|
        priority = group.map { _1.chars }.inject(:&).first
        PRIORITY_MAP[priority]
      end.sum
    end

    private

    def divide_into_compartments(rucksack)
      rucksack.each_slice(rucksack.length/2)
    end

  end
end

