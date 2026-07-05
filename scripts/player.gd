extends CharacterBody2D
# این اسکریپت مغزِ کاراکتر بازیکنه.
# CharacterBody2D یک نودِ مخصوص کاراکترهاست که خودش برخورد با زمین و دیوار رو مدیریت می‌کنه.

# --- تنظیمات حرکت ---
# @export یعنی این مقدارها رو می‌تونی از داخل ادیتور Godot هم تغییر بدی، بدون دست‌زدن به کد.
@export var speed: float = 300.0          # سرعت راه رفتن (پیکسل بر ثانیه)
@export var jump_velocity: float = -600.0 # نیروی پرش. منفیه چون در Godot محورِ y به سمت پایینه، پس بالا رفتن = عدد منفی
@export var gravity: float = 1500.0       # جاذبه (پیکسل بر ثانیه در ثانیه)


# _physics_process هر فریمِ فیزیک اجرا میشه (حدود ۶۰ بار در ثانیه).
# delta یعنی «چقدر زمان از فریم قبل گذشته» — باهاش حرکت روی همه‌ی کامپیوترها یکنواخت میشه.
func _physics_process(delta: float) -> void:
	# ۱) جاذبه: اگه رو زمین نیستیم، مدام به سرعتِ عمودی اضافه کن تا بیفتیم پایین
	if not is_on_floor():
		velocity.y += gravity * delta

	# ۲) پرش: فقط وقتی روی زمین هستیم و دکمه‌ی پرش تازه فشار داده شده
	#    ("ui_accept" به‌طور پیش‌فرض = Space یا Enter)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# ۳) حرکت افقی:
	#    get_axis عددی بین ۱- (چپ) تا ۱+ (راست) میده. ("ui_left"/"ui_right" = کلیدهای جهت‌دار)
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0.0:
		velocity.x = direction * speed
		# کاراکتر رو به سمتِ حرکت بچرخون (چپ/راست). flip_h تصویر رو آینه‌ای می‌کنه.
		$Body.flip_h = direction < 0.0
		# چون داره حرکت می‌کنه، انیمیشن رو پخش کن (اگه از قبل پخش می‌شه، ادامه می‌ده)
		$Body.play("idle")
	else:
		# اگه دکمه‌ای فشار داده نشده، نرم به سمت صفر کم کن تا بایسته (نه توقفِ ناگهانی)
		velocity.x = move_toward(velocity.x, 0.0, speed)
		# وایساده: انیمیشن رو متوقف کن و رو فریمِ اول (شماره ۰) ثابت نگه دار
		$Body.stop()
		$Body.frame = 0

	# ۴) move_and_slide حرکت رو با در نظر گرفتنِ برخوردها انجام میده. این خط جادوی اصلیه.
	move_and_slide()
