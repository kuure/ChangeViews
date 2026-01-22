//
//  FirstView.swift
//  ChangeViews
//
//  Created by jlk on 11/20/25.
//
import SwiftUI

struct FirstView: View {
    var body: some View {
        VStack {
            Image(systemName: "sun.max.fill")
                .font(.system(size: 80))
                .foregroundColor(.orange)

            Text("First View")
                .font(.title)
                .fontWeight(.bold)

            Text("This is the first view with a sun icon")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: 300)
        .background(Color.yellow.opacity(0.2))
        .cornerRadius(15)
    }
}

#Preview {
    FirstView()
}
