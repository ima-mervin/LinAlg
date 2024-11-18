//
//  TrackInputView.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/18/24.
//
//ob5tcgrkl08864at5on8d6
//6rqhFgbbKwnb9MLmUQDhG6

import SwiftUI
struct TrackInputView: View {
    @State private var trackId: String = ""
    @State private var api = SpotifyAPI()
    @State private var track: Track?
    @State private var features: AudioFeatures?
    @State private var mood: MoodColorAnalyzer.MoodColor?
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        VStack {
            Text("Enter Spotify Track ID")
                .font(.title)
            
            TextField("Track ID", text: $trackId)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Button("Get Token") {
                Task {
                    try? await api.getClientCredentialsToken()
                }
            }
            .buttonStyle(.bordered)
            
            Button("Get Track") {
                Task {
                    track = try? await api.getTrack(id: trackId)
                }
            }
            .buttonStyle(.bordered)
            .disabled(trackId.isEmpty)
            
            Button("Get Features") {
                Task {
                    features = try? await api.getAudioFeatures(for: trackId)
                }
            }
            .buttonStyle(.bordered)
            .disabled(trackId.isEmpty)
            
            Button("Get Mood") {
                guard let features else { return }
                mood = MoodColorAnalyzer.analyzeMood(from: features)
            }
            .buttonStyle(.borderedProminent)
            .disabled(features == nil)
            
            if let mood {
                mood.color
                    .frame(width: 200, height: 200)
                    .cornerRadius(100)
                
                Text(mood.mood)
                    .font(.headline)
                    .padding()
            }
        }
        .padding()
        .navigationTitle("Track Input")
        .navigationBarBackButtonHidden(false)
    }
}

#Preview {
    NavigationStack {
        TrackInputView()
    }
}
