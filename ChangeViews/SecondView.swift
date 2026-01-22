//
//  SecondView.swift
//  ChangeViews
//
//  Created by jlk on 11/20/25.
//

import SwiftUI

struct SecondView: View {
    var body: some View {
        VStack {
            Image(systemName: "moon.stars.fill")
                .font(.system(size: 80))
                .foregroundColor(.purple)

            Text("Second View")
                .font(.title)
                .fontWeight(.bold)

            Text("This is the second view with a moon icon")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: 300)
        .background(Color.purple.opacity(0.2))
        .cornerRadius(15)
    }
}

#Preview {
    SecondView()
}
