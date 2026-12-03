package day3

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    data, err := os.read_entire_file("day3/input.txt", context.allocator)
    if err != nil {
        fmt.eprintln("Error reading file:", err)
        return
    }
    forest := strings.trim_right(string(data), "\r\n")
    lines := strings.split_lines(forest)

    fmt.println("Part1:", part1(lines))
    fmt.println("Part2:", part2(lines))
}

part1 :: proc(lines: []string) -> int {
    square_count := 0
    for y in 0..<len(lines) {
        for x in 0..<len(lines[y]) {
            if lines[y][x] == '#' {
                for x2 in x + 1..<len(lines[y]) {
                    if is_square(lines, y, x, x2 - x) {
                        square_count += 1
                    }
                }
            }
        }
    }
    return square_count
}

is_square :: proc(lines: []string, y: int, x: int, side: int) -> bool {
    in_forest_bounds := y + side < len(lines) && x + side < len(lines[0])
    if !in_forest_bounds {
        return false
    }

    top_left_tree := lines[y][x] == '#'
    top_right_tree := lines[y][x + side] == '#'
    bottom_right_tree := lines[y + side][x + side] == '#'
    botton_left_tree := lines[y + side][x] == '#'
    
    return top_left_tree && top_right_tree && bottom_right_tree && botton_left_tree
}

part2 :: proc(lines: []string) -> int {
    square_count := 0
    for y in 0..<len(lines) {
        for x in 0..<len(lines[y]) {
            if lines[y][x] == '#' {
                for x2 in x + 1..<len(lines[y]) {
                    for rotation in 0..<(len(lines) - y) {
                        if is_rotated_square(lines, y, x, x2 - x, rotation) {
                            square_count += 1
                        }
                    }
                }
            }
        }
    }

    return square_count
}

is_rotated_square :: proc(lines: []string, y: int, x: int, side: int, rotation: int) -> bool {
    in_forest_bounds_x := x + side < len(lines[0]) && x - rotation >= 0
    in_forest_bounds_y := y + side + rotation < len(lines)
    if !(in_forest_bounds_x && in_forest_bounds_y) {
        return false;
    }

    corner_1 := lines[y][x] == '#'
    corner_2 := lines[y + rotation][x + side] == '#'
    corner_3 := lines[y + side + rotation][x + side - rotation] == '#'
    corner_4 := lines[y + side][x - rotation] == '#'

    return corner_1 && corner_2 && corner_3 && corner_4
}
