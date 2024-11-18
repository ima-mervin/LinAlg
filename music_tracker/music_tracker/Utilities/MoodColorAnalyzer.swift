//
//  MoodColorAnalyzer.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/14/24.
//

import SwiftUI

enum MoodColorAnalyzer {
    struct MoodColor {
        let color: Color
        let mood: String
    }
    
    static func analyzeMood(from features: AudioFeatures) -> MoodColor {
        let valence = features.valence
        let energy = features.energy
        
        if valence >= 0.7 {
            if energy >= 0.7 {
                return MoodColor(
                    color: Color(
                        hue: 0.13,
                        saturation: 0.9,
                        brightness: 1.0
                    ),
                    mood: "Energetic & Happy"
                )
            } else {
                return MoodColor(
                    color: Color(
                        hue: 0.08,
                        saturation: 0.6,
                        brightness: 1.0
                    ),
                    mood: "Peaceful & Content"
                )
            }
        } else if valence >= 0.4 {
            if energy >= 0.6 {
                return MoodColor(
                    color: Color(
                        hue: 0.35,
                        saturation: 0.8,
                        brightness: 0.9
                    ),
                    mood: "Lively & Balanced"
                )
            } else {
                return MoodColor(
                    color: Color(
                        hue: 0.6,
                        saturation: 0.4,
                        brightness: 1.0
                    ),
                    mood: "Calm & Neutral"
                )
            }
        } else {
            if energy >= 0.6 {
                return MoodColor(
                    color: Color(
                        hue: 0.83,
                        saturation: 0.8,
                        brightness: 0.8
                    ),
                    mood: "Intense & Dark"
                )
            } else {
                return MoodColor(
                    color: Color(
                        hue: 0.65,
                        saturation: 0.7,
                        brightness: 0.7
                    ),
                    mood: "Melancholic"
                )
            }
        }
    }
}
