//
//  AuthManager.swift
//  Instagram
//
//  Created by Rahul Acharya on 05/11/26.
//

import FirebaseAuth

public class AuthManager {
    
    static let shared = AuthManager()
    
    // MARK: - Public
    
    public func registerNewUser(username: String, email: String, password: String, complection: @escaping (Bool) -> Void) {
        /*
         - Check if user name is available
         - Check if email is available
         */
        
        DatabaseManager.shared.canCreateNewUser(with: email, username: username) { canCreate in
            if canCreate {
                /*
                 - Create Account
                 - Insert account to database
                 */
                Auth.auth().createUser(withEmail: email, password: password) { authDataResult, error in
                    guard error == nil, authDataResult != nil else {
                        // Firebase auth could not create account
                        complection(false)
                        return
                    }
                    
                    // Insert into databased
                    DatabaseManager.shared.insertNewUser(with: email, username: username) { inserted in
                        if inserted {
                            //
                            complection(true)
                            return
                        } else {
                            // Failed to insert to database
                            complection(false)
                            return
                        }
                    }
                }
            } else {
                complection(false)
            }
        }
    }
    
    public func loginUser(
        username: String?,
        email: String?,
        password: String,
        completion: @escaping ((Bool)-> Void)
    ) {
        if let email {
            // email log in
            
            Auth.auth().signIn(withEmail: email, password: password) { authDataResult, error in
                guard authDataResult != nil, error == nil else {
                    completion(false)
                    return
                }
                
                completion(true)
            }
            
        }
        
        if let username {
            // Username log in
        }
    }
    
    /// Attempt to log out firebase user
    /// - Parameter completion:
    public func logOut(completion: (Bool) -> Void) {
        do {
            try Auth.auth().signOut()
            completion(true)
        } catch {
            print(error)
            completion(false)
        }
    }
}
