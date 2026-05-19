# Project Name

Lab 6 — Task 3: калории и индекс массы тела (Swift)

## Description

Расчёт **ИМТ (BMI)** и суточной энергии (**BMR** по уравнению **Гарриса–Бенедикта**, метрическая форма Revised из литературы) с учётом уровня активности (сегменты «тренировок в неделю»). Язык: **Swift 5+**, интерфейс **SwiftUI**.

## Installation

1. **File → New → Project → App**, Interface **SwiftUI**, Life Cycle **SwiftUI App**.  
2. Замените автоматически созданный `@main` файл кодом из `CalorieBMIApp.swift` (**удалите** второй `@main`, если Xcode создал дубликат).  
3. Добавьте при необходимости `Info.plist` значения для ориентаций (по умолчанию Xcode задаёт Portrait).

## Usage

Введите возраст, массу (кг), рост (см), выберите пол и активность. Нажмите **Рассчитать** — появятся **BMI** и оценка зоны, а также **суточные калории (kcal)** с учётом коэффициента активности.

## Authors

Veko Yaroslav — vekoyarik@gmail.com

## Links and Additional Notes

- Harris–Benedict revised equations (Mifflin–St Jeor — другая модель; здесь используется классическая HB revised для метрических единиц из практикума).
