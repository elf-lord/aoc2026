package day1

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:sort"

id_to_count: map[int]int

compare_ids :: proc(a: int, b: int) -> int {
    a_count := id_to_count[a]
    b_count := id_to_count[b]
    return -sort.compare_ints(a_count, b_count)
}

main :: proc() {
    data, err := os.read_entire_file("day1/input.txt", context.allocator)
    if err != nil {
        fmt.eprintln("Error reading file:", err)
        return
    }
    lines := strings.split_lines(string(data))
    for line in lines {
        id, ok := strconv.parse_int(line)
        if ok {
            id_to_count[id] += 1
        }
    }
    ids := make([dynamic]int, 0)
    for id, count in id_to_count {
        append(&ids, id)
    }
    sort.bubble_sort_proc(ids[:], compare_ids) 
    most_common_product := ids[0] * ids[1] * ids[2]
    l := len(ids)
    least_common_product := ids[l - 1] * ids[l - 2] * ids[l - 3]
    fmt.println("Part 1:", most_common_product)
    fmt.println("Part 2:", least_common_product)
}
