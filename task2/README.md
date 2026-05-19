# Project Name

Lab 6 — Task 2: погода и сведения о городе (Objective‑C)

## Description

- Шесть городов; температура и цвет подписи зависят от значения; данные — **массив/словарь**.
- **Локализация:** English, Русский, **Беларуская** (третий язык на выбор).
- **Упражнение 2.2, вариант 1:** при выборе города выводятся **герб**, **страна**; не менее **двух** городов в каждой стране, не менее **двух** стран, одна страна — **Литва**.

В каталоге лежит код **без Storyboard** (интерфейс в `ViewController`). Добавьте изображения гербов в **Assets** (см. ниже).

## Installation

1. Xcode → **File → New → Project → iOS → App**, Language **Objective‑C**, Interface **Storyboard** (затем можно удалить Storyboard и следовать шагам ниже — проще для опытных) **или** создайте пустой проект и подключите файлы вручную.  
2. Скопируйте в проект: `main.m`, `AppDelegate.*`, `SceneDelegate.*` (см. примечание), `ViewController.*`, `L6CityCatalog.*`.  
3. Если используете **только AppDelegate + window** (как в старых шаблонах): в **Info.plist** удалите `Application Scene Manifest` и добавьте в `AppDelegate` создание `UIWindow` (см. комментарий в `AppDelegate.m` в репозитории — вариант A).  
4. Для шаблона **со Scene** оставьте `SceneDelegate` и корневой контроллер из прилагаемого `SceneDelegate.m`.  
5. Добавьте **Localizable.strings** для `en`, `ru`, `be` (каталоги `*.lproj` из репозитория).  
6. В **Assets.xcassets** создайте **Image Sets** с именами:  
   `coat_vilnius`, `coat_kaunas`, `coat_warsaw`, `coat_krakow`, `coat_riga`, `coat_daugavpils` (временно можно дублировать одну заглушку).  
7. В настройках проекта → **Info → Localizations** добавьте English, Russian, Belarusian.

## Usage

Введите город (**латиницей**, как в списке: *Vilnius, Kaunas, Warsaw, Krakow, Riga, Daugavpils*) и нажмите **Refresh**. Отобразятся температура, цвет текста, герб и страна.

## Authors

Veko Yaroslav — vekoyarik@gmail.com

## Links and Additional Notes

- [Objective‑C style guide (Ray Wenderlich)](https://github.com/raywenderlich/objective-c-style-guide)
- Ключи гербов можно заменить реальными изображениями (авторские права учитывать).
