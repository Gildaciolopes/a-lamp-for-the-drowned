class_name KeeperStats
extends Resource
## Tuning values of the keeper (data/keeper.tres).

## Walking speed in screen pixels per second. Keep speed / fps near the 3.5 px stride of the
## walk sheet or the feet skate.
@export var walk_speed := 36.0
## Walk cycle playback, frames per second.
@export var walk_fps := 10.0
## Where the keeper's feet start on the island screen.
@export var start := Vector2i(160, 102)
