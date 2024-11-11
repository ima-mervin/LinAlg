//
//  ContentView.swift
//  music_mood
//
//  Created by Ima Mervin on 11/11/24.
//

import SwiftUI

var apiKey: String? {
    Bundle.main.object(forInfoDictionaryKey: "API_KEY") as? String
}

var baseURL: String? {
    Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String }


}
struct ContentView: View {
    var body: some View {
        VStack {
            Text(apiKey ?? "No API Key")
            Text(baseURL ?? "No Base URL")
        }
        padding ()
    }
}


#Preview {
    ContentView()
｝
