# Shared by every shrine. Shrine-specific setup lives in each shrine's own load file
scoreboard objectives add ec.engine dummy
scoreboard objectives add ec.active dummy
scoreboard objectives add ec.left minecraft.custom:minecraft.leave_game
function #eldencraft:shrine_load
