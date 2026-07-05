extends AnimatableBody2D
# سکوی ابری. AnimatableBody2D نودی است که وقتی حرکت می‌کند، کاراکترِ روی خودش را هم با خودش می‌برد.

# --- تنظیمات حرکت (از داخل ادیتور هم قابل تغییرند) ---
@export var move_distance: float = 200.0  # چقدر جابه‌جا شود (پیکسل)
@export var move_speed: float = 60.0      # با چه سرعتی (پیکسل بر ثانیه)
@export var start_moving: bool = true     # از همان اول حرکت کند؟

var _start_x: float
var _dir: float = 1.0

func _ready() -> void:
	_start_x = position.x  # نقطه‌ی شروع را حفظ کن

func _physics_process(delta: float) -> void:
	if not start_moving:
		return
	# ابر را افقی جابه‌جا کن
	position.x += _dir * move_speed * delta
	# وقتی به لبه رسید، برگرد (رفت‌وبرگشت)
	if position.x > _start_x + move_distance:
		position.x = _start_x + move_distance
		_dir = -1.0
	elif position.x < _start_x:
		position.x = _start_x
		_dir = 1.0
