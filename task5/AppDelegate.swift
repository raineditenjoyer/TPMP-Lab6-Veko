import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        window = UIWindow(frame: UIScreen.main.bounds)

        let trainingVC = TrainingViewController()
        trainingVC.tabBarItem = UITabBarItem(
            title: NSLocalizedString("tab_training", comment: ""),
            image: UIImage(systemName: "function"),
            tag: 0
        )

        let aboutVC = AboutViewController()
        aboutVC.tabBarItem = UITabBarItem(
            title: NSLocalizedString("tab_about", comment: ""),
            image: UIImage(systemName: "info.circle"),
            tag: 1
        )

        let tab = UITabBarController()
        tab.viewControllers = [
            UINavigationController(rootViewController: trainingVC),
            UINavigationController(rootViewController: aboutVC),
        ]

        window?.rootViewController = tab
        window?.makeKeyAndVisible()
        return true
    }
}
