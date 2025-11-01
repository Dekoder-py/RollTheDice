//
//  ContentView.swift
//  RollTheDice
//
//  Created by Kyle B on 02/11/2025.
//

import SwiftUI

struct ContentView: View {
    @State var currentImage: String = "dice1"
    
    private func roll() {
        let number = Int.random(in: 1...6)
        currentImage = "dice\(number)"
    }
    
    var body: some View {
        VStack {
            Image(currentImage)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 120, height: 120)
                .border(Color.black, width: 4)

            Button(action: roll) {
                Text("Roll!")
                    .font(Font.largeTitle.bold())
                    .tint(Color.gray)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
