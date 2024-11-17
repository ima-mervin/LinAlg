//
//  SpotifyAPI.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/13/24.
//    private static let clientID = "26fa71dd6e21481caaa2fea79654afd4"
//    private static let clientSecret = "1e8e60b8f8864df7894a20e098780611"
import Foundation

class SpotifyAPI {
    private static let clientID = "26fa71dd6e21481caaa2fea79654afd4"
    private static let clientSecret = "1e8e60b8f8864df7894a20e098780611"
    private static var accessToken: String?
    private static var tokenExpirationTime: Date?
    
    static func fetchAccessToken(completion: @escaping (Result<String, Error>) -> Void) {
        if let token = accessToken, let expirationTime = tokenExpirationTime, expirationTime > Date() {
            completion(.success(token))
            return
        }
        
        let authString = "\(clientID):\(clientSecret)".data(using: .utf8)!.base64EncodedString()
        
        var request = URLRequest(url: URL(string: "https://accounts.spotify.com/api/token")!)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.setValue("Basic \(authString)", forHTTPHeaderField: "Authorization")
        request.httpBody = "grant_type=client_credentials".data(using: .utf8)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data received", code: 0, userInfo: nil)))
                return
            }
            
            do {
                let json = try JSONDecoder().decode(AccessTokenResponse.self, from: data)
                accessToken = json.accessToken
                tokenExpirationTime = Date().addingTimeInterval(TimeInterval(json.expiresIn))
                completion(.success(json.accessToken))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    static func fetchAudioFeatures(for trackID: String, completion: @escaping (Result<AudioFeaturesResponse, Error>) -> Void) {
        fetchAccessToken { result in
            switch result {
            case .success(let token):
                var request = URLRequest(url: URL(string: "https://api.spotify.com/v1/audio-features/\(trackID)")!)
                request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
                
                URLSession.shared.dataTask(with: request) { data, response, error in
                    if let error = error {
                        completion(.failure(error))
                        return
                    }
                    
                    guard let data = data else {
                        completion(.failure(NSError(domain: "No data received", code: 0, userInfo: nil)))
                        return
                    }
                    
                    do {
                        let audioFeatures = try JSONDecoder().decode(AudioFeaturesResponse.self, from: data)
                        completion(.success(audioFeatures))
                    } catch {
                        completion(.failure(error))
                    }
                }.resume()
                
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
