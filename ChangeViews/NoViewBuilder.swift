//
//  NoViewBuilder.swift
//  ChangeViews
//
//  Created by jlk on 11/20/25.
//

import SwiftUI

struct ContentView3: View {
    @State private var selectedViewIndex = 0

    // Define your views in an array
    private let views: [AnyView] = [
        AnyView(FirstView()),
        AnyView(SecondView()),
        AnyView(ThirdView())
        // Add more views here as needed:
        // AnyView(FourthView()),
        // AnyView(FifthView()),
    ]

    
    var body: some View {
        VStack(spacing: 20) {
            // Display selected view
            views[selectedViewIndex]

            HStack(spacing: 20) {
                ForEach(0..<views.count, id: \.self) { index in
                    Button(action: {
                        withAnimation {
                            selectedViewIndex = index
                            print("\(index + 1) Clicked")
                        }
                    }) {
                        Text("\(index + 1)")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                }
            }
        }
        .padding()
    }
}
