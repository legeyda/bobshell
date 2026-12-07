
shelduck import ../assert.sh
shelduck import ./upper.sh



test_1() {
	bobshell_str_upper abc
	assert_result_equals true ABC
}

test_2() {
	bobshell_str_upper ABC
	assert_result_equals true ABC
}

test_3() {
	bobshell_str_upper привет
	assert_result_equals true ПРИВЕТ
}

test_4() {
	x='Lorem ipsum dolor sit amet, consectetur adipiscing elit,
sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.
Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.
Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.'

	X='LOREM IPSUM DOLOR SIT AMET, CONSECTETUR ADIPISCING ELIT,
SED DO EIUSMOD TEMPOR INCIDIDUNT UT LABORE ET DOLORE MAGNA ALIQUA.
UT ENIM AD MINIM VENIAM, QUIS NOSTRUD EXERCITATION ULLAMCO LABORIS NISI UT ALIQUIP EX EA COMMODO CONSEQUAT.
DUIS AUTE IRURE DOLOR IN REPREHENDERIT IN VOLUPTATE VELIT ESSE CILLUM DOLORE EU FUGIAT NULLA PARIATUR.
EXCEPTEUR SINT OCCAECAT CUPIDATAT NON PROIDENT, SUNT IN CULPA QUI OFFICIA DESERUNT MOLLIT ANIM ID EST LABORUM.'

	bobshell_str_upper "$x"
	assert_result_equals true "$X"
}

test_5() {
	x='Далеко-далеко за словесными горами в стране гласных и согласных живут рыбные тексты.
Вдали от всех живут они в буквенных домах на берегу Семантика большого языкового океана.
Маленький ручеек Даль журчит по всей стране и обеспечивает ее всеми необходимыми правилами.
Эта парадигматическая страна, в которой жаренные члены предложения залетают прямо в рот.
Даже всемогущая пунктуация не имеет власти над рыбными текстами, ведущими безорфографичный образ жизни.
Однажды одна маленькая строчка рыбного текста по имени Lorem ipsum решила выйти в большой мир грамматики.
Великий Оксмокс предупреждал ее о злых запятых, диких знаках вопроса и коварных точках с запятой,
но текст не дал сбить себя с толку.
Он собрал семь своих заглавных букв, подпоясал инициал за пояс и пустился в дорогу.'

	X='ДАЛЕКО-ДАЛЕКО ЗА СЛОВЕСНЫМИ ГОРАМИ В СТРАНЕ ГЛАСНЫХ И СОГЛАСНЫХ ЖИВУТ РЫБНЫЕ ТЕКСТЫ.
ВДАЛИ ОТ ВСЕХ ЖИВУТ ОНИ В БУКВЕННЫХ ДОМАХ НА БЕРЕГУ СЕМАНТИКА БОЛЬШОГО ЯЗЫКОВОГО ОКЕАНА.
МАЛЕНЬКИЙ РУЧЕЕК ДАЛЬ ЖУРЧИТ ПО ВСЕЙ СТРАНЕ И ОБЕСПЕЧИВАЕТ ЕЕ ВСЕМИ НЕОБХОДИМЫМИ ПРАВИЛАМИ.
ЭТА ПАРАДИГМАТИЧЕСКАЯ СТРАНА, В КОТОРОЙ ЖАРЕННЫЕ ЧЛЕНЫ ПРЕДЛОЖЕНИЯ ЗАЛЕТАЮТ ПРЯМО В РОТ.
ДАЖЕ ВСЕМОГУЩАЯ ПУНКТУАЦИЯ НЕ ИМЕЕТ ВЛАСТИ НАД РЫБНЫМИ ТЕКСТАМИ, ВЕДУЩИМИ БЕЗОРФОГРАФИЧНЫЙ ОБРАЗ ЖИЗНИ.
ОДНАЖДЫ ОДНА МАЛЕНЬКАЯ СТРОЧКА РЫБНОГО ТЕКСТА ПО ИМЕНИ LOREM IPSUM РЕШИЛА ВЫЙТИ В БОЛЬШОЙ МИР ГРАММАТИКИ.
ВЕЛИКИЙ ОКСМОКС ПРЕДУПРЕЖДАЛ ЕЕ О ЗЛЫХ ЗАПЯТЫХ, ДИКИХ ЗНАКАХ ВОПРОСА И КОВАРНЫХ ТОЧКАХ С ЗАПЯТОЙ,
НО ТЕКСТ НЕ ДАЛ СБИТЬ СЕБЯ С ТОЛКУ.
ОН СОБРАЛ СЕМЬ СВОИХ ЗАГЛАВНЫХ БУКВ, ПОДПОЯСАЛ ИНИЦИАЛ ЗА ПОЯС И ПУСТИЛСЯ В ДОРОГУ.'

	bobshell_str_upper "$x"
	assert_result_equals true "$X"
}
