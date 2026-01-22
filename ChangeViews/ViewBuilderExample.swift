//
//  ViewBuilderExample.swift
//  ChangeViews
//
//  Created by jlk on 11/20/25.
//

import SwiftUI

struct ContentView2: View {
    @State private var selectedViewIndex = 0

    var body: some View {
        VStack(spacing: 20) {
            // Display selected view
            Group {
                switch selectedViewIndex {
                case 0: FirstView()
                case 1: SecondView()
                case 2: ThirdView()
                    // Add more cases as needed
                default: Text("View not found")
                }
            }

            HStack(spacing: 20) {
                ForEach(0..<viewCount, id: \.self) { index in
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

    private var viewCount: Int {
        3 // Change this number to add/remove views
    }
}
