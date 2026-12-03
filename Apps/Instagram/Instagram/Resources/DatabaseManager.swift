//
//  DatabaseManager.swift
//  Instagram
//
//  Created by Rahul Acharya on 05/11/26.
//

import FirebaseDatabase

public class DatabaseManager {
    
    static let shared = DatabaseManager()
    
    private let database = Database.database().reference()
    
    // MARK: - Public
    
    /// Check if username and email is available
    /// - Parameters:
    ///   - email: String representing email
    ///   - username: String representing username
    ///   - completion: completion handler
    public func canCreateNewUser(with email: String, username:String, completion: (Bool) -> Void) {
        completion(true)
    }
    
    /// Insert new user data to databse
    /// - Parameters:
    ///   - email: String representing email
    ///   - username: String representing username
    ///   - completion: Async call for result if database entry succeeded
    ///   - Ref: https://firebase.google.com/docs/database/ios/read-and-write?hl=en
    public func insertNewUser(with email: String, username:String, completion: @escaping (Bool) -> Void) {
        database.child(email.safeDatabaseKey()).setValue(["username": username]) { error, _ in
            if error == nil {
                // succeeeded
                completion(true)
                return
            } else {
                // failed
                completion(false)
                return
            }
        }
    }
    
    // MARK: - Private
    private func safeKey() {
        
    }
}
