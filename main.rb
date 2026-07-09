# frozen_string_literal: true

require_relative 'bubble_sort'

list = %w[4 3 78 2 0 2].map(&:to_i)

p BubbleSort.bubble_sort(list)
