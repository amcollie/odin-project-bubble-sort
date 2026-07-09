module BubbleSort
    module_function

    def bubble_sort(list)
        number_of_iterations = 0
        change = false
        while number_of_iterations < list.length - 1
            list, change = sort(list, number_of_iterations)
            break unless change
            number_of_iterations += 1
        end

        list
    end


    def sort(list, number_of_iterations)
        change = false
        for i in 0...list.length - number_of_iterations - 1
            temp = nil
            if list[i] > list[i + 1]
                temp = list[i]
                list[i] = list[i + 1]
                list[i + 1] = temp
                change = true
            end
        end
        return list, change
    end
end