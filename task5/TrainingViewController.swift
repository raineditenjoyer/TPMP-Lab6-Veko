import UIKit

final class TrainingViewController: UIViewController {
    private let operationControl = UISegmentedControl(items: [])
    private let digitControl = UISegmentedControl(items: [])
    private let leftField = UITextField()
    private let rightField = UITextField()
    private let computeButton = UIButton(type: .system)
    private let resultLabel = UILabel()

    private lazy var rootStack: UIStackView = {
        let rowFields = UIStackView(arrangedSubviews: [leftField, rightField])
        rowFields.axis = .horizontal
        rowFields.spacing = 12
        rowFields.distribution = .fillEqually

        let stack = UIStackView(arrangedSubviews: [
            operationControl,
            digitControl,
            rowFields,
            computeButton,
            resultLabel,
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = NSLocalizedString("training_title", comment: "")
        view.backgroundColor = .systemBackground
        configureControls()
        layoutStack()
    }

    private func configureControls() {
        operationControl.insertSegment(withTitle: NSLocalizedString("op_mul", comment: ""), at: 0, animated: false)
        operationControl.insertSegment(withTitle: NSLocalizedString("op_div", comment: ""), at: 1, animated: false)
        operationControl.selectedSegmentIndex = 0

        digitControl.insertSegment(withTitle: NSLocalizedString("digits_1", comment: ""), at: 0, animated: false)
        digitControl.insertSegment(withTitle: NSLocalizedString("digits_2", comment: ""), at: 1, animated: false)
        digitControl.selectedSegmentIndex = 0

        [leftField, rightField].forEach { field in
            field.borderStyle = .roundedRect
            field.keyboardType = .numberPad
            field.textAlignment = .center
            field.font = .monospacedDigitSystemFont(ofSize: 20, weight: .regular)
        }
        leftField.placeholder = NSLocalizedString("placeholder_a", comment: "")
        rightField.placeholder = NSLocalizedString("placeholder_b", comment: "")

        var cfg = UIButton.Configuration.filled()
        cfg.title = NSLocalizedString("compute", comment: "")
        computeButton.configuration = cfg
        computeButton.addTarget(self, action: #selector(computeTapped), for: .touchUpInside)

        resultLabel.numberOfLines = 0
        resultLabel.textAlignment = .center
        resultLabel.font = .preferredFont(forTextStyle: .body)
        resultLabel.text = NSLocalizedString("result_placeholder", comment: "")
    }

    private func layoutStack() {
        view.addSubview(rootStack)
        let g = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            rootStack.leadingAnchor.constraint(equalTo: g.leadingAnchor, constant: 16),
            rootStack.trailingAnchor.constraint(equalTo: g.trailingAnchor, constant: -16),
            rootStack.topAnchor.constraint(equalTo: g.topAnchor, constant: 16),
        ])
    }

    @objc
    private func computeTapped() {
        view.endEditing(true)

        let modeOneDigit = digitControl.selectedSegmentIndex == 0
        let lowerBound = modeOneDigit ? 1 : 10
        let upperBound = modeOneDigit ? 9 : 99

        guard
            let a = Int(leftField.text ?? ""),
            let b = Int(rightField.text ?? "")
        else {
            resultLabel.text = NSLocalizedString("error_input", comment: "")
            return
        }

        guard a >= lowerBound, a <= upperBound, b >= lowerBound, b <= upperBound else {
            resultLabel.text = String(
                format: NSLocalizedString("error_range_format", comment: ""),
                lowerBound,
                upperBound
            )
            return
        }

        let isMul = operationControl.selectedSegmentIndex == 0
        if isMul {
            let p = a * b
            resultLabel.text = String(format: NSLocalizedString("result_mul_format", comment: ""), a, b, p)
            return
        }

        if b == 0 {
            resultLabel.text = NSLocalizedString("error_div_zero", comment: "")
            return
        }

        if a % b == 0 {
            resultLabel.text = String(format: NSLocalizedString("result_div_int_format", comment: ""), a, b, a / b)
        } else {
            let q = Double(a) / Double(b)
            resultLabel.text = String(format: NSLocalizedString("result_div_double_format", comment: ""), a, b, q)
        }
    }
}
