import SwiftUI

struct ContentView: View {

    @State private var selectedView: ViewSelection = .first

    enum ViewSelection {
        case first, second, third
    }

    var body: some View {
        VStack(spacing: 20) {
            // Display selected view
            switch selectedView {
            case .first:
                FirstView()
            case .second:
                SecondView()
            case .third:
                ThirdView()
            }

            HStack(spacing: 20) {
                ForEach([ViewSelection.first, .second, .third], id: \.self) { view in
                    Button(action: {
                        withAnimation {
                            selectedView = view
                            print("\(viewNumber(for: view)) Clicked")
                        }
                    }) {
                    
                        Text("\(viewNumber(for: view))")
                         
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

    private func viewNumber(for view: ViewSelection) -> String {
        switch view {
        case .first: return "1"
        case .second: return "2"
        case .third: return "3"
        }
    }
}

#Preview {
    ContentView()
}
