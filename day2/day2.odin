#+feature dynamic-literals

package day2

import "core:fmt"
import "core:os"
import "core:strings"

color_to_number := map[rune]int {
    'r' = 0,
    'o' = 1,
    'y' = 2,
    'g' = 3,
    'b' = 4,
    'v' = 5,
}

color_to_count: map[rune]int

main :: proc() {
    data, err := os.read_entire_file("day2/input.txt", context.allocator)
    if err != nil {
        fmt.eprintln("Error reading file:", err)
        return
    }
    program := strings.trim_right(string(data), "\r\n")
    fmt.println("Part 1:", part_1(program))
    fmt.println("Part 2:", part_2(program))
}

part_1 :: proc(program: string) -> int {
    current_waypoint := 0
    distance_traveled := 0
    for command in program {
        distance_traveled += get_distance(current_waypoint, command)
        current_waypoint = color_to_number[command]
    }
    return distance_traveled
}

part_2 :: proc(program: string) -> int {
    for c in program {
        color_to_count[c] += 1
    }

    total_distance := 0
    current := 0
    for {
        any_colors_left := false
        best_color := 'a'
        best_color_distance := 0

        for color, count in color_to_count {
            if (count == 0) {
                continue;
            }
            any_colors_left = true
            distance_to_that_color := get_distance(current, color)
            if distance_to_that_color > best_color_distance {
                best_color_distance = distance_to_that_color
                best_color = color
            }
        }

        if !any_colors_left {
            break;
        }

        current = color_to_number[best_color]
        total_distance += best_color_distance
        color_to_count[best_color] -= 1
        if color_to_count[best_color] > 0 {
            total_distance += 6 * color_to_count[best_color]
            color_to_count[best_color] = 0
        }
    }
    return total_distance
}

get_distance :: proc(current: int, command: rune) -> int {
    command_number := color_to_number[command]
    distance := command_number - current
    if distance <= 0 {
        distance += 6
    }
    return distance
}
