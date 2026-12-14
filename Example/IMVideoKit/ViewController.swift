import UIKit
import IMVideoKit

final class ViewController: UIViewController {
    private let label = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "IMVideoKit"
        view.backgroundColor = .systemBackground
        label.numberOfLines = 0
        label.text = IMVideoKit.shared.isLicenseFilePresent
            ? "IMVideoKitResources.bundle 里找到了 SDK 授权 .lic"
            : "没有找到 .lic。检查 IMVideoKitResources 是否打进 App。"
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            label.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor)
        ])
    }
}
