//
//  ThirdView.swift
//  ChangeViews
//
//  Created by jlk on 11/20/25.
//

import SwiftUI

struct ThirdView: View {
    var body: some View {
        VStack {

            Image(systemName: "globe.americas.fill")
                .font(.system(size: 80))
                .foregroundColor(.green)

            Text("Third View")
                .font(.title)
                .fontWeight(.bold)

            Text("This is the third view with an earth icon")
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: 300)
        .background(Color.green.opacity(0.2))
        .cornerRadius(15)
    }
}

#Preview {
    ThirdView()
}
