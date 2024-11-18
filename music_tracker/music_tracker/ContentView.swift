//
//  ContentView.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/11/24.
//

import SwiftUI

struct ContentView: View {
    private var api = SpotifyAPI()
    
    @State private var track: Track?
    @State private var features: AudioFeatures?
    @State private var mood: MoodColorAnalyzer.MoodColor?

    var body: some View {
        VStack {
            Button("get token") {
                Task {
                    try? await api.getClientCredentialsToken()
//                    print("done")
                }
            }

            Button("get track") {
                Task {
                    track = try? await api.getTrack(id: "6rqhFgbbKwnb9MLmUQDhG6")
//                    print(track?.name ?? " nope")
//                    print("done")
                }
            }

            Button("get features") {
                Task {
                    features = try? await api.getAudioFeatures(for: "6rqhFgbbKwnb9MLmUQDhG6")
//                    print(features?.energy ?? .infinity)
//                    print("done")
                }
            }

            Button("get mood") {
                guard let features else { return }
                mood = MoodColorAnalyzer.analyzeMood(from: features)
            }

            if let mood {
                mood.color
            }

        }
        .padding()
//        .onAppear {
//            Task {
//                try? await api.getClientCredentialsToken()
//                let track = try? await api.getTrack(id: "6rqhFgbbKwnb9MLmUQDhG6")
//                print(track?.name ?? "nope")
//            }

//            print()
//        }
    }
}

#Preview {
    ContentView()
}
