execute unless data storage lookout:tmp list[0] run return 0
data modify storage lookout:tmp cur set from storage lookout:tmp list[0]
data remove storage lookout:tmp list[0]
function lookout:watch/scan_next_one
function lookout:watch/scan_next
