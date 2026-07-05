extends Area2D
# دکمه‌ی قرمز. وقتی کاراکتر روی آن بپرد/فرود بیاید، فشرده می‌شود و حرکتِ ابرها را روشن می‌کند.

@export var press_offset: float = 5.0   # چند پیکسل به سمت پایین فشرده شود
var _pressed: bool = false

func _ready() -> void:
	# وقتی چیزی وارد ناحیه‌ی دکمه شد، تابعِ زیر صدا زده می‌شود
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if _pressed:
		return  # فقط یک بار فعال می‌شود
	if body.name != "Player":
		return  # فقط کاراکترِ بازیکن دکمه را فعال کند، نه چیزهای دیگر
	_pressed = true
	# ظاهر: کلاهکِ قرمز را به سمت پایین بِبَر (حسِ فشرده‌شدن)
	$Cap.position.y += press_offset
	# همه‌ی ابرها را روشن کن
	get_tree().call_group("clouds", "activate")
