import SwiftUI

struct ContentView: View {
    
    @State private var focusMinutes = 90
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                Text("LockIn")
                    .font(.system(size: 42, weight: .bold))
                    .foregroundColor(.white)
                
                Stepper("Focus Time: \(focusMinutes) min",
                        value: $focusMinutes,
                        in: 15...300,
                        step: 15)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(12)
                    .foregroundColor(.white)
                    .frame(width: 300)
                
                Button(action: {
                    print("Focus session started")
                }) {
                    Text("Start Focus Session")
                        .fontWeight(.bold)
                        .frame(width: 250, height: 55)
                        .background(Color.white)
                        .foregroundColor(.black)
                        .cornerRadius(16)
                }
            }
        }
        .frame(minWidth: 700, minHeight: 500)
    }
}

#Preview {
    ContentView()
}
