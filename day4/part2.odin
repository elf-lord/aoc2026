package day4

import "core:fmt"
import "core:strings"

part2 :: proc(barcodes: []string) -> int {
    one_big_barcode := strings.join(barcodes, "")
    return min_instruction_count_fast(one_big_barcode)
}

min_instruction_count_fast :: proc(barcode: string) -> int {
    instruction_count := 0
    unique_colors := make(map[rune]int)
    defer delete(unique_colors)
    last_unique_color_index := 0

    for color, color_index in barcode {
        if color == '?' do continue

        _, exists := unique_colors[color]
        if !exists {
            last_unique_color_index = color_index
        }
        unique_colors[color] = 1
    }

    //fmt.println("Unique:", unique_colors)

    if len(unique_colors) <= 1 {
        return 1
    }

    min_program_length := len(unique_colors)
    max_program_length := len(barcode)

    //fmt.println("program range:", min_program_length, max_program_length)

    for program_length in min_program_length..=max_program_length {
        for program_start in 0..=len(barcode) - program_length {
            program := barcode[program_start:program_start + program_length]
            if makes_barcode_smart(program, barcode) {
                //fmt.println(program, "MATCH")
                return program_length
            }
        }
    }
    return 0
}

makes_barcode_smart :: proc(program: string, barcode: string) -> bool {
    program_bytes := make([]u8, len(program))
    copy(program_bytes, program)
    defer delete(program_bytes)

    program_index := 0
    result := true
    for barcode_index in 0..<len(barcode) {
        color := barcode[barcode_index]
        if program_bytes[program_index] == '?' && color != '?' {
            program_bytes[program_index] = color
        }
        instruction := program_bytes[program_index]


        match := color == '?' || instruction == color
        if !match {
            result = false
            break;
        }


        program_index = (program_index + 1) % len(program)
    }

    return result
}
