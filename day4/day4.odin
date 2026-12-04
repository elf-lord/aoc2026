package day4

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    data, err := os.read_entire_file("day4/input.txt", context.allocator)
    file_string := strings.trim_right(string(data), "\r\n")
    barcodes := strings.split_lines(file_string)
    fmt.println("Part 1:", part1(barcodes))
    fmt.println("Part 2:", part2(barcodes))
}
