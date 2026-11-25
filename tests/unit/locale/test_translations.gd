extends GdUnitTestSuite
## The game ships in English and Brazilian Portuguese: both catalogs must load and differ.


func after_test() -> void:
	TranslationServer.set_locale("en")


func test_english_title_loads() -> void:
	TranslationServer.set_locale("en")
	assert_str(tr("GAME_TITLE")).is_equal("A Lamp for the Drowned")


func test_portuguese_title_loads() -> void:
	TranslationServer.set_locale("pt_BR")
	assert_str(tr("GAME_TITLE")).is_equal("Uma Luz para os Afogados")
