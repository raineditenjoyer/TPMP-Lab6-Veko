# Project Name

Lab 6 — Task 5: умножение и деление (вариант 1)

## Description

Две **сцены** — вкладки **Tab Bar**: (1) тренировка умножения/деления для **одно-** и **двузначных** чисел — тип операции и разрядность выбираются **Segmented Control**, значения — в **Text Field**; (2) краткая справка.

- Локализация: **en**, **ru**, **be** (как третий язык).  
- Вёрстка: **Auto Layout** + вертикальные/горизонтальные **UIStackView** для адаптации к размерам и ориентации.

Реализация: **UIKit** без Storyboard (программно), точка входа — `AppDelegate` + `UIWindow` (**без** SwiftUI Scene — см. примечание).

## Installation

1. **File → New → Project → iOS → App**, Interface **Swift**, хранилище интерфейса **None** (или Storyboard — тогда игнорируйте Main).  
2. Удалите автоматически созданные `ContentView.swift` / `App` с `@main`, если они конфликтуют.  
3. Добавьте в проект файлы: `AppDelegate.swift`, `TrainingViewController.swift`, `AboutViewController.swift`.  
4. В **Info.plist** удалите **Application Scene Manifest** (используется классический `AppDelegate` с `window`). Включите **Supports multiple orientations** при необходимости.  
5. Подключите `Localizable.strings` для `en`, `ru`, `be`.

## Usage

На вкладке **Тренировка** выберите операцию и тип чисел, введите два числа в допустимых диапазонах и нажмите **Вычислить**.

## Authors

Veko Yaroslav — vekoyarik@gmail.com

## Links and Additional Notes

- [Auto Layout + StackView (Twilio blog)](https://www.twilio.com/blog/2018/05/xcode-auto-layout-swift-ios.html)
