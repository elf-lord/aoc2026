package day4

import "core:fmt"
import "core:math"

part1 :: proc(barcodes: []string) -> int {
    instructions_total := 0

    for barcode in barcodes {
        instruction_count := min_instruction_count(barcode)
        instructions_total += instruction_count
        //fmt.println(barcode, instruction_count)
    }

    return instructions_total
}

min_instruction_count :: proc(barcode: string) -> int {
    unique_colors := make(map[rune]struct{})
    defer delete(unique_colors)

    //fmt.println("===BARCODE===", barcode)

    for color in barcode {
        if color != '?' {
            unique_colors[color] = {}
        }
    }

    if len(unique_colors) <= 1 {
        //fmt.println("Trivial")
        return 1
    }


    unique_colors_array := make([dynamic]rune, 0, len(unique_colors))
    defer delete(unique_colors_array) 
    for color, _ in unique_colors {
        append(&unique_colors_array, color)
    }


    for program_length in len(unique_colors)..=len(barcode) {
        programs := placements_with_repetition(unique_colors_array[:], program_length)
        for program in programs {
            if makes_barcode(program, barcode) {
                //fmt.println(program)
                return len(program)
            }
            //fmt.println(program, "DISCARDED")
        }
    }
    return 0
}

placements_with_repetition :: proc(elements: []rune, k: int) -> [][]rune {
    n := len(elements)
    placements_count := int(math.pow(f32(n), f32(k)))
    result := make([][]rune, placements_count)

    for m in 0..<placements_count {
        result[m] = make([]rune, k)
        x := m
        for i := k - 1; i >= 0; i -= 1 {
            result[m][i] = elements[x % n]
            x /= n
        }
    }

    return result
}

makes_barcode :: proc(program: []rune, barcode: string) -> bool {
    result := true
    instruction_index := 0    
    for barcode_index in 0..<len(barcode) {
        match := barcode[barcode_index] == '?' || u8(program[instruction_index]) == barcode[barcode_index]
        if (!match) {
            result = false
            break;
        }
        instruction_index = (instruction_index + 1) % len(program)
    }
    return result
}
