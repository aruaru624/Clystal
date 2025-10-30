import Foundation
import RealmSwift
import UIKit
import CoreStore

class AppDelegate: NSObject, UIApplicationDelegate {

  func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
      
//      UserDefaults.standard.set(0, forKey: "level")
     
      let CurrentSchemaVersion = 10 // 現在の SchemaVersion を、どこかに管理しておくといい。

      
      let config = Realm.Configuration(schemaVersion: UInt64(CurrentSchemaVersion), migrationBlock: { migration, oldSchemaVersion in
        if (oldSchemaVersion < CurrentSchemaVersion) {
          // 必要に応じて、パラメーターを操作。
          // 変数を追加するだけなら、中の処理は不要
          
          // version 1
          if oldSchemaVersion < 1 {
            
            // 今回の例では、
            // Userクラスに "name" があれば、"nickname"にその値を入れる。
            
          }

        }
      })

      Realm.Configuration.defaultConfiguration = config
      return true
  }
    // 回転可能か設定する。外部から変更できるよう静的としている
        /*
            ・回転許可：UIInterfaceOrientationMask.all
            ・縦固定　：UIInterfaceOrientationMask.partrait
            ・横固定　：UIInterfaceOrientationMask.landscape
            ・その他　：https://developer.apple.com/documentation/uikit/uiinterfaceorientationmask/
        */
        static var orientationLock = UIInterfaceOrientationMask.all
        // 設定の変更通知がされた時に呼ばれるデリゲート
        func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
            return AppDelegate.orientationLock
        }
//    func
}
