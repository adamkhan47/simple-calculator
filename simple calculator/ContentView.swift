import SwiftUI

struct ContentView: View {

    @State private var number1 = ""
    @State private var number2 = ""
    @State private var result = ""
    @State private var operation = ""
    
    let options = ["+", "-", "*", "/"]

    var body: some View {

        VStack(spacing: 20) {

            Text("Simple Calculator")
                .font(.largeTitle)
            
            TextField("First Number", text: $number1)
                .textFieldStyle(.roundedBorder)
            
            Picker("Operation", selection: $operation) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
            
            
            TextField("Second Number", text: $number2)
                .textFieldStyle(.roundedBorder)

            Button("Operate") {

                let num1 = Double(number1) ?? 0
                let num2 = Double(number2) ?? 0
                
                if (operation == "-") {
                    result = "\(num1 - num2)"
                }
                else if (operation == "*") {
                    result = "\(num1 * num2)"
                }
                else if (operation == "/") {
                    result = "\(num1 / num2)"
                }
                else {
                    result = "\(num1 + num2)"
                }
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
