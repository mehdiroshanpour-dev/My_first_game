extends AnimatableBody2D
# سکوی ابری. AnimatableBody2D نودی است که وقتی حرکت می‌کند، کاراکترِ روی خودش را هم با خودش می‌برد.

# --- تنظیمات حرکت (از داخل ادیتور هم قابل تغییرند) ---
@export var move_distance: float = 200.0  # چقدر جابه‌جا شود (پیکسل)
@export var move_speed: float = 60.0      # با چه سرعتی (پیکسل بر ثانیه)

var _active: bool = false   # اولش خاموش است؛ با فشردنِ دکمه روشن می‌شود
var _start_x: float
var _dir: float = 1.0

func _ready() -> void:
	_start_x = position.x
	# عضوِ گروهِ "clouds" شو تا دکمه بتواند همه‌ی ابرها را با یک فرمان روشن کند
	add_to_group("clouds")

# این تابع را دکمه صدا می‌زند تا ابر شروع به حرکت کند
func activate() -> void:
	_active = true

func _physics_process(delta: float) -> void:
	if not _active:
		return  # تا وقتی فعال نشده، ثابت بمان
	# ابر را افقی جابه‌جا کن (رفت‌وبرگشت)
	position.x += _dir * move_speed * delta
	if position.x > _start_x + move_distance:
		position.x = _start_x + move_distance
		_dir = -1.0
	elif position.x < _start_x:
		position.x = _start_x
		_dir = 1.0
