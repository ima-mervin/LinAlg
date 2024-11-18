//
//  SpotifyAPI.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/13/24.
//    private static let clientID = "26fa71dd6e21481caaa2fea79654afd4"
//    private static let clientSecret = "1e8e60b8f8864df7894a20e098780611"
import Foundation

class SpotifyAPI {
    static let shared = SpotifyAPI()
    private let baseURL = SpotifyConfig.apiBaseURL
    private let clientId = SpotifyConfig.clientId
    private let clientSecret = SpotifyConfig.clientSecret
    
    private var accessToken: String?
    private var tokenExpirationDate: Date?
    
    private func isTokenValid() -> Bool {
        guard let expirationDate = tokenExpirationDate,
              let _ = accessToken else {
            return false
        }
        // Consider token invalid 5 minutes before actual expiration
        return expirationDate > Date().addingTimeInterval(300)
    }
    
    private func getClientCredentialsToken() async throws -> String {
        let authString = "\(clientId):\(clientSecret)".data(using: .utf8)!.base64EncodedString()
        let endpoint = "\(SpotifyConfig.authBaseURL)/token"
        
        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Basic \(authString)", forHTTPHeaderField: "Authorization")
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.httpBody = "grant_type=client_credentials".data(using: .utf8)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        struct TokenResponse: Codable {
            let accessToken: String
            let expiresIn: Int
            
            enum CodingKeys: String, CodingKey {
                case accessToken = "access_token"
                case expiresIn = "expires_in"
            }
        }
        
        let tokenResponse = try JSONDecoder().decode(TokenResponse.self, from: data)
        self.accessToken = tokenResponse.accessToken
        self.tokenExpirationDate = Date().addingTimeInterval(TimeInterval(tokenResponse.expiresIn))
        
        return tokenResponse.accessToken
    }
    
    private func getValidToken() async throws -> String {
        if isTokenValid(), let token = accessToken {
            return token
        }
        return try await getClientCredentialsToken()
    }
    
    func getTrack(id: String) async throws -> Track {
        let token = try await getValidToken()
        let endpoint = "\(baseURL)/tracks/\(id)"
        
        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(Track.self, from: data)
    }
    
    func getAudioFeatures(trackId: String) async throws -> AudioFeatures {
        let token = try await getValidToken()
        let endpoint = "\(baseURL)/audio-features/\(trackId)"
        
        guard let url = URL(string: endpoint) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(AudioFeatures.self, from: data)
    }
}
