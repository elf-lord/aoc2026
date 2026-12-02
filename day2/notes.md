```
if (command_number == current_waypoint) {
    distance_traveled += 6
}
else if (current_waypoint < command_number) {
    distance_traveled += command_number - current_waypoint
}
else {
    distance_traveled += 6 + command_number - current_waypoint
}
```
