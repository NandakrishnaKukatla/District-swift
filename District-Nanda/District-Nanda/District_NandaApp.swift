//
//  District_NandaApp.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI
import GoogleSignIn
import GoogleSignInSwift
import UIKit

@main
struct District_NandaApp: App {
    var body: some Scene {
        WindowGroup {
            Sigin_in_page()
        }
    }
}


extension UIApplication {
  static var topViewController: UIViewController? {
    guard let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let root = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController
    else { return nil }
    var top = root
    while let presented = top.presentedViewController {
      top = presented
    }
    return top
  }
}
