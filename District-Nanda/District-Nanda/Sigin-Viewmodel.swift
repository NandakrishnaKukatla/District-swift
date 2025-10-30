//
//  Sigin-Viewmodel.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 13/09/25.
//

import Foundation
import GoogleSignIn
import GoogleSignInSwift
import Combine


@MainActor
final class SigninViewModel: ObservableObject {
    
    @Published var user : GIDGoogleUser?
    @Published var Errormessage : String?
    
    
    func signin() async {
        guard let presenter = UIApplication.topViewController else { return }
        
        do{
            
            let result : GIDSignInResult = try await withCheckedThrowingContinuation { (cont :
            CheckedContinuation<GIDSignInResult,Error>) in
                GIDSignIn.sharedInstance.signIn(withPresenting: presenter) { result, error in
                    
                    if let error{
                        cont.resume(throwing: error)
                    }else if let result{
                        cont.resume(returning: result)
                    }else {
                        cont.resume(throwing: NSError(
                            domain: "GoogleSignIn",
                            code: -1,
                            userInfo: [NSLocalizedDescriptionKey: "Unknown sign-in error"]
                        ))
                    }
                }
                    
        }
            
            self.user = result.user
            self.Errormessage = nil
            
        }catch let error as NSError{
        
            if error.code == -5{
                self.Errormessage = "You canceld the signin"
                print("User canceled sign-in.")
            }else {
                self.Errormessage = "Google Sign-In failed: \(error.localizedDescription)"
                print("Google Sign-In failed:", error)
            }
        
        }
    }
    
    func signout(){
        GIDSignIn.sharedInstance.signOut()
        self.user = nil
    }
    
    
    var profile : (name : String, email : String, imageUrl : URL?)?{
        guard let user else { return nil }
        return (user.profile?.name ?? "",
                user.profile?.email ?? "",
                user.profile?.imageURL(withDimension: 128))
    }
    
}
