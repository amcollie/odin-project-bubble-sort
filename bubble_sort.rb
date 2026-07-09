# frozen_string_literal: true

# The BubbleSort module provides a method to sort an array of comparable elements using
# the bubble sort algorithm.
module BubbleSort
  module_function

  def bubble_sort(list)
    number_of_iterations = 0
    while number_of_iterations < list.length
      list, change = sort(list, number_of_iterations)
      break unless change

      number_of_iterations += 1
    end

    list
  end

  def sort(list, number_of_iterations)
    change = false
    (0...list.length - number_of_iterations - 1).each do |i|
      if list[i] > list[i + 1]
        list[i], list[i + 1] = list[i + 1], list[i]
        change = true
      end
    end
    [list, change]
  end
end
