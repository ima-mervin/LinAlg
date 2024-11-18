//
//  Models.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/17/24.
//


struct AccessTokenResponse: Codable {
    let accessToken: String
    let tokenType: String
    let expiresIn: Int
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case tokenType = "token_type"
        case expiresIn = "expires_in"
    }
}

struct Track: Codable {
    let id: String
    let name: String
    let artists: [Artist]
    let album: Album
    let durationMs: Int
    let popularity: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case artists
        case album
        case durationMs = "duration_ms"
        case popularity
    }
}

struct Artist: Codable {
    let id: String
    let name: String
}

struct Album: Codable {
    let id: String
    let name: String
    let images: [Image]
}

struct Image: Codable {
    let url: String
    let height: Int
    let width: Int
}

struct AudioFeatures: Codable {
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
