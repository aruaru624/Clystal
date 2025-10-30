import SwiftUI

struct PopupView: View {
    @State var inputName = ""
    
    var body: some View {
        VStack{
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            TextField("Type your project name", text: $inputName)
            Text("When use it?")
        }
        
    }
}

#Preview {
    PopupView()
}
