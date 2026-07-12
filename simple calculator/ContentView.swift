import SwiftUI

struct ContentView: View {

    @State private var number1 = ""
    @State private var number2 = ""
    @State private var result = ""

    var body: some View {

        VStack(spacing: 20) {

            Text("Simple Calculator")
                .font(.largeTitle)
            
            TextField("First Number", text: $number1)
                .textFieldStyle(.roundedBorder)

            TextField("Second Number", text: $number2)
                .textFieldStyle(.roundedBorder)

            Button("Add") {

                let num1 = Double(number1) ?? 0
                let num2 = Double(number2) ?? 0

                result = "\(num1 + num2)"
            }

            Text("Result: \(result)")
                .font(.title2)

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
