import SwiftUI

@main
struct CalorieBMIApp: App {
    var body: some Scene {
        WindowGroup {
            BMICalculatorView()
        }
    }
}

struct BMICalculatorView: View {
    @State private var ageText: String = "21"
    @State private var weightText: String = "70"
    @State private var heightText: String = "175"
    @State private var isMale: Bool = true
    @State private var activityIndex: Int = 1
    @State private var resultText: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Возраст (лет)", text: $ageText)
                        .keyboardType(.numberPad)
                    TextField("Масса (кг)", text: $weightText)
                        .keyboardType(.decimalPad)
                    TextField("Рост (см)", text: $heightText)
                        .keyboardType(.decimalPad)
                } header: {
                    Text("Исходные данные")
                }

                Section {
                    Picker("Пол", selection: $isMale) {
                        Text("Мужской").tag(true)
                        Text("Женский").tag(false)
                    }
                    .pickerStyle(.segmented)

                    Picker("Тренировок в неделю (диапазон)", selection: $activityIndex) {
                        Text("0").tag(0)
                        Text("1–2").tag(1)
                        Text("3–5").tag(2)
                        Text("6+").tag(3)
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Text("Параметры Гарриса–Бенедикта")
                }

                Section {
                    Button("Рассчитать") {
                        resultText = computeSummary()
                    }
                    if !resultText.isEmpty {
                        Text(resultText)
                            .font(.body)
                    }
                } header: {
                    Text("Результат")
                }
            }
            .navigationTitle("BMI / BMR")
        }
    }

    private func computeSummary() -> String {
        guard let age = Int(ageText.trimmingCharacters(in: .whitespaces)),
              let weight = Double(weightText.replacingOccurrences(of: ",", with: ".")),
              let heightCm = Double(heightText.replacingOccurrences(of: ",", with: ".")),
              age > 0, weight > 0, heightCm > 0
        else {
            return "Проверьте ввод: возраст и положительные числа."
        }

        let heightM = heightCm / 100.0
        let bmi = weight / (heightM * heightM)
        let bmiCategory = Self.bmiCategory(for: bmi)

        let bmr = Self.harrisBenedictRMR(
            isMale: isMale,
            weightKg: weight,
            heightCm: heightCm,
            age: age
        )
        let factor = Self.activityMultiplier(forSegment: activityIndex)
        let maintenance = bmr * factor

        let formatter = NumberFormatter()
        formatter.maximumFractionDigits = 0
        formatter.locale = Locale(identifier: "ru_RU")

        let bmiStr = String(format: "%.1f", bmi)
        let bmrStr = formatter.string(from: NSNumber(value: bmr)) ?? String(Int(bmr.rounded()))
        let maintStr = formatter.string(from: NSNumber(value: maintenance)) ?? String(Int(maintenance.rounded()))

        return """
        ИМТ: \(bmiStr) — \(bmiCategory)
        BMR (покой), ккал/сут: \(bmrStr)
        Поддержание веса (× активность \(String(format: "%.2f", factor))): \(maintStr) ккал/сут
        """
    }

    private static func bmiCategory(for value: Double) -> String {
        switch value {
        case ..<18.5: return "недостаточная масса"
        case 18.5..<25: return "норма"
        case 25..<30: return "избыточная масса"
        default: return "ожирение"
        }
    }

    private static func harrisBenedictRMR(
        isMale: Bool,
        weightKg: Double,
        heightCm: Double,
        age: Int
    ) -> Double {
        if isMale {
            return 88.362 + (13.397 * weightKg) + (4.799 * heightCm) - (5.677 * Double(age))
        }
        return 447.593 + (9.247 * weightKg) + (3.098 * heightCm) - (4.330 * Double(age))
    }

    private static func activityMultiplier(forSegment index: Int) -> Double {
        switch index {
        case 0: return 1.20
        case 1: return 1.375
        case 2: return 1.550
        default: return 1.725
        }
    }
}

struct BMICalculatorView_Previews: PreviewProvider {
    static var previews: some View {
        BMICalculatorView()
    }
}
