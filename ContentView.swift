//
//  ContentView.swift
//  OnDevice_SpeachToText_TinyASR_SPM
//
//  Created by Ajit Satarkar on 31/12/26.
//

import SwiftUI
import TinyASRKit

struct ContentView: View {
    @StateObject private var asr = Recognizer()
    @State private var language = "en"
    private let languages = [("en", "English"), ("hi", "Hindi"), ("mr", "Marathi")]

    /// Mobility example: turn "take me to X" into a destination (English only).
    private var destination: String? {
        let text = asr.committed.lowercased()
        for phrase in ["take me to ", "navigate to ", "drop me at "] {
            if let r = text.range(of: phrase, options: .backwards) {
                let place = text[r.upperBound...].prefix { !".?!,".contains($0) }
                if !place.isEmpty { return String(place).capitalized }
            }
        }
        return nil
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("On Device AI").font(.headline.bold())
            Text("Speech To Text Conversion").font(.subheadline.bold())
            Picker("Language", selection: $language) {
                ForEach(languages, id: \.0) { Text($0.1).tag($0.0) }
            }
            .pickerStyle(.segmented)
            .disabled(asr.isListening)

            ScrollView {
                Text("\(Text(asr.committed)) \(Text(asr.partial).foregroundColor(.secondary))")
                    .font(.title3)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            if let destination {
                Label("Destination: \(destination)", systemImage: "mappin.and.ellipse")
                    .font(.headline)
            }
            Text(asr.status).font(.footnote).foregroundColor(.secondary)
            Button(asr.isListening ? "Stop" : "Start speaking") {
                asr.isListening ? asr.stop() : asr.start(language: language)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}
