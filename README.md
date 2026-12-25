# Рецепти – Лабораториска вежба 2 (МИС)

**Индекс:** 236010

Мобилна апликација во Flutter за прегледување рецепти. Податоците се земаат од [TheMealDB API](https://www.themealdb.com/api.php).

## Функционалности

- Листа на сите категории со слика и краток опис, со пребарување
- Приказ на јадењата од избрана категорија во grid, со пребарување
- Детален приказ на рецепт: слика, состојки, инструкции и YouTube линк (ако постои)
- Рандом рецепт на денот преку копчето во горниот десен агол

## Структура на проектот

- `lib/models` - класи за категорија, јадење и рецепт
- `lib/services` - повиците кон API
- `lib/screens` - екрани
- `lib/widgets` - заеднички компоненти

## Користени пакети

- `http` - за повици кон API
- `url_launcher` - за отворање на YouTube линкот

## Стартување

```bash
flutter pub get
flutter run
```

## Screenshots

| Категории | Пребарување категории | Јадења по категорија |
|---|---|---|
| <img src="screenshots/01_kategorii.png" width="250"> | <img src="screenshots/02_prebaruvanje_kategorii.png" width="250"> | <img src="screenshots/03_jadenja.png" width="250"> |

| Пребарување јадења | Рецепт | Состојки и инструкции |
|---|---|---|
| <img src="screenshots/04_prebaruvanje_jadenja.png" width="250"> | <img src="screenshots/05_recept.png" width="250"> | <img src="screenshots/06_recept_instrukcii.png" width="250"> |

| Рандом рецепт на денот |
|---|
| <img src="screenshots/07_random_recept.png" width="250"> |
