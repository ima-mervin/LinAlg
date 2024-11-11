//
//  ContentView.swift
//  
//
//  Created by Ima Mervin on 11/10/24.
//


import SwiftUI

struct ContentView: View {
    var body: some View {
        Vstack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("hello, world!")
        }
        .padding()
    }
}

#Preview{
    ContentView()
}
