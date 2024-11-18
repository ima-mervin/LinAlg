//
//  Welcome.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/18/24.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Spotify Mood Tracker")
                    .font(.largeTitle)
                    .padding()
                
                Text("Discover the mood of your favorite tracks")
                    .font(.subheadline)
                    .padding()
                
                NavigationLink(destination: TrackInputView()) {
                    Text("Let's Get Started")
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
        }
    }
}

#Preview {
    WelcomeView()
}
