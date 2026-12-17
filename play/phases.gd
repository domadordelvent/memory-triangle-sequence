extends RefCounted
const UI = preload("res://play/kit.gd")

static func show_step(content: VBoxContainer, step: int):
	content.add_theme_constant_override("separation",12)
	content.get_node("Title").hide()
	content.get_node("Round").hide()
	var row := content.get_node_or_null("Steps")
	if not row:
		row = UI.layer(content,50,0)
		row.name = "Steps"
		row.draw.connect(_draw.bind(row))
		var stats := UI.layer(content,58,1)
		stats.name = "Metrics"
	row.set_meta("phase",step)
	row.queue_redraw()
	UI.metrics(content.get_node("Metrics"),[[UI.LOGO,"Round",Flow.round_number],[UI.STEP,"Level",Flow.difficulty_level],[UI.SCORE,"Points",Flow.score],[UI.HIT,"Correct",Flow.results.correct],[UI.MISS,"Errors",Flow.results.incorrect]])

static func _draw(c: Control):
	var phase: int = c.get_meta("phase")
	var pitch := c.size.x/3
	for i in 3:
		var tint := UI.MINT if i<=phase else UI.MUTED
		var left := pitch*i
		if i<2: c.draw_line(Vector2(left+pitch-46,25),Vector2(left+pitch-5,25),UI.LINE,2)
		c.draw_style_box(UI.box(Color("254649") if i==phase else UI.PANEL,tint if i==phase else UI.LINE,12),Rect2(left,6,38,38))
		if i==0: c.draw_texture_rect(UI.LOGO,Rect2(left+4,10,30,30),false,tint)
		elif i==1:
			c.draw_line(Vector2(left+11,25),Vector2(left+27,25),tint,2)
			c.draw_line(Vector2(left+19,17),Vector2(left+19,33),tint,2)
		else:
			for j in 4: c.draw_rect(Rect2(left+11+j%2*10,17+floori(j/2.0)*10,6,6),tint)
		UI.text(c,["Memorize","Calculate","Recall"][i],left+46,31,16,tint)
