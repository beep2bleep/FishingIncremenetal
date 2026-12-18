extends SceneTree

func _initialize():
	call_deferred("run")

func run():
	var path = "res://Games/RowDivers/Translations/catalog.json"
	var catalog = JSON.parse_string(FileAccess.get_file_as_string(path))
	var locales = root.get_node("SaveHandler").available_locales(false)
	var failures = 0
	var checked = 0
	for locale in locales:
		TranslationServer.set_locale(locale)
		if TranslationServer.translate("ONE_MORE_TIME") == "ONE_MORE_TIME":
			failures += 1
		var messages = catalog.get(locale, {})
		for source in catalog.en:
			checked += 1
			var expected = messages.get(source, "")
			if expected.strip_edges().is_empty() or TranslationServer.translate(source) != expected:
				failures += 1
				if failures <= 10:
					print("Mismatch ", locale, " ", source, " => ", TranslationServer.translate(source), " expected ", expected)
	print("Steam localization ", locales.size(), " locales, ", checked, " messages, ", failures, " mismatches")
	quit(0 if failures == 0 and locales.size() == 17 and checked > 0 else 1)
