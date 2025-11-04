//
//  ContentView.swift
//  Three Letter Word
//
//  Created by Edwin Tovar on 11/4/25.
//

import SwiftUI

struct ContentView: View {
    @State private var letter = ""
    @State private var counter = 0
    @State private var selectedLetters = ["", "", ""]
    let alphatbet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    var body: some View {
        VStack {
            Text("Three Letter Word")
                .font(.largeTitle)
                .bold()
                .padding()
            Text("Tap the gray box to change the letter")
            CustomeLetterBox(color: .gray , text: letter)
                .onTapGesture {
                    let position = alphatbet.index(alphatbet.startIndex, offsetBy: counter)
                    letter = String(alphatbet[position])
                    counter += 1
                    if counter == alphatbet.count {
                        counter = 0
                    }
                }
            Text("Tap a red box to select the letter")
            HStack {
                ForEach(0..<3) { index in
                    CustomeLetterBox(color: .red, text: selectedLetters[index])
                        .onTapGesture {
                            selectedLetters[index] = letter
                        }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

struct CustomeLetterBox : View {
    let color : Color
    let text : String
    var body : some View {
        ZStack {
            color
            Text(text)
                .font(.system(size: 90))
                .fontWeight(.heavy)
        }
        .frame(width: 120 , height: 120)
    }
}
