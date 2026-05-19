import UIKit

final class AboutViewController: UIViewController {
    private let textView = UITextView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = NSLocalizedString("about_title", comment: "")
        view.backgroundColor = .systemBackground

        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.isEditable = false
        textView.font = .preferredFont(forTextStyle: .body)
        textView.text = NSLocalizedString("about_text", comment: "")

        view.addSubview(textView)
        let g = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            textView.leadingAnchor.constraint(equalTo: g.leadingAnchor, constant: 16),
            textView.trailingAnchor.constraint(equalTo: g.trailingAnchor, constant: -16),
            textView.topAnchor.constraint(equalTo: g.topAnchor, constant: 16),
            textView.bottomAnchor.constraint(equalTo: g.bottomAnchor, constant: -16),
        ])
    }
}
