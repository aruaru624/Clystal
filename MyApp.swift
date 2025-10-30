import SwiftUI

//@available(iOS 16.0, *)
@available(iOS 17.0, *)
@main
struct MyApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
    }
}
