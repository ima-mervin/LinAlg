//
//  SpotifyAPI.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/13/24.
//

import Foundation

class SpotifyAPI {
    private static let clientID = "26fa71dd6e21481caaa2fea79654afd4"//client id
    private static let clientSecret = "1e8e60b8f8864df7894a20e098780611"//client secret
    private static var accessToken: String?

    static func fetchAccessToken(completion: @escaping (Result<String, Error>) -> Void) {
        guard let url = URL(string: "https://accounts.spotify.com/api/token") else {
            completion(.failure(NSError(domain: "com.example.app", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.setValue("Basic \(("\(clientID):\(clientSecret)").data(using: .utf8)?.base64EncodedString() ?? "")", forHTTPHeaderField: "Authorization")
        request.httpBody = "grant_type=client_credentials".data(using: .utf8)

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode),
                  let data = data else {
                completion(.failure(NSError(domain: "com.example.app", code: -1, userInfo: [NSLocalizedDescriptionKey: "API request failed"])))
                return
            }

            do {
                let decodedResponse = try JSONDecoder().decode(SpotifyAccessTokenResponse.self, from: data)
                self.accessToken = decodedResponse.accessToken
                completion(.success(decodedResponse.accessToken))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    static func fetchAudioFeatures(for trackID: String, completion: @escaping (Result<AudioFeaturesResponse, Error>) -> Void) {
        guard let accessToken = accessToken else {
            completion(.failure(NSError(domain: "com.example.app", code: -1, userInfo: [NSLocalizedDescriptionKey: "Access token not available"])))
            return
        }

        guard let url = URL(string: "https://api.spotify.com/v1/audio-features/\(trackID)") else {
            completion(.failure(NSError(domain: "com.example.app", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }

        var request = URLRequest(url: url)
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.httpMethod = "GET"

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode),
                  let data = data else {
                completion(.failure(NSError(domain: "com.example.app", code: -1, userInfo: [NSLocalizedDescriptionKey: "API request failed"])))
                return
            }

            do {
                let audioFeaturesResponse = try JSONDecoder().decode(AudioFeaturesResponse.self, from: data)
                completion(.success(audioFeaturesResponse))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}

struct SpotifyAccessTokenResponse: Codable {
    let accessToken: String
    let tokenType: String
    let expiresIn: Int
}

struct AudioFeaturesResponse: Codable {
    let acousticness: Double
    let danceability: Double
    let energy: Double
    let instrumentalness: Double
    let liveness: Double
    let loudness: Double
    let speechiness: Double
    let tempo: Double
    let valence: Double
}
