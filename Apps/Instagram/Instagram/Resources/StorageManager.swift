//
//  StorageManager.swift
//  Instagram
//
//  Created by Rahul Acharya on 05/11/26.
//

import FirebaseStorage

public class StorageManager {
    
    static let shared = StorageManager()
    
    private let bucket  = Storage.storage().reference()
    
    public enum IGStorageManagerError: Error {
        case failedTodownload
    }
    
    // MARK: - Public
    
    public func uploadUserPost(model: UserPost, completion: @escaping (Result<URL, Error>) -> Void) {
        
    }
    
    public func downloadImage(with reference: String, completion: @escaping (Result<URL, IGStorageManagerError>) -> Void) {
        bucket.child(reference).downloadURL { url, error in
            guard let url, error == nil else {
                completion(.failure(.failedTodownload))
                return
            }
            
            
        }
    }
}

public enum UserPostType {
    case photo, video
}

public struct UserPost {
    let postType: UserPostType
}
