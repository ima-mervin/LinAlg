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
