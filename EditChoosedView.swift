import SwiftUI

struct Symbol: Identifiable {
    var id = UUID()
    var image: String
    var name: String
}

@available(iOS 17.0, *)
struct EditChoosedView:View{
    let symbols = [Symbol(image: "drop.fill", name: "drop"),
                   Symbol(image: "flame.fill", name: "flame"),
                   Symbol(image: "bolt.fill", name: "bolt"),
                   Symbol(image: "leaf.fill", name: "leaf"),
                   Symbol(image: "hare.fill", name: "hare"),
                   Symbol(image: "tortoise.fill", name: "tortoise")
    ]
    let columns: [GridItem] = [GridItem(.adaptive(minimum: 200, maximum: 250),spacing: 5)]
    
    @State var toCreate = false
    var body: some View{
        NavigationView{
            ScrollView{
                LazyVGrid(columns:columns) {
                    ForEach(symbols){ symbol in
                        ZStack{
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 200,height: 200)
                                .foregroundColor(Color.brown)
                            VStack{
                                Image(systemName: symbol.image)
                                Text(symbol.name)
                            }
                        }
                    }
                    ZStack{
                        RoundedRectangle(cornerRadius: 10)
                            .frame(width: 200,height: 200)
                            .foregroundColor(Color.brown)
                        Image(systemName: "plus")
                            .frame(width: 100,height: 100)
                            .scaledToFill()
                        Button(action:{
                            toCreate = true
                        }){
                            RoundedRectangle(cornerRadius: 10)
                                .frame(width: 200,height: 200)
                                .foregroundColor(Color.blue)
                        }
//                        .frame(width: 200,height: 200)
                    }
                    
                }
            }
            NavigationLink(destination: HomeView(),isActive: $toCreate){
                EmptyView()
            }
        }
        .navigationViewStyle(.stack)
    }
}
