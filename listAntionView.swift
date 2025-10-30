//import SwiftUI
//
//struct listAntionView: View {
//    
//    @State var crystals:[CrystalInformation] = [CrystalInformation(clear: false, name: "aaa", location: CGPoint(x: 1, y: 1)),CrystalInformation(clear: false, name: "aa", location: CGPoint(x: 1, y: 1)),CrystalInformation(clear: false, name: "a", location: CGPoint(x: 1, y: 1)),CrystalInformation(clear: false, name: "a", location: CGPoint(x: 1, y: 1))]
//    
//    var body: some View {
////        ScrollView{
//            HStack{
//                Spacer()
//                List(crystals.indices, id: \.self) { index in
//                    HStack() {
//                        ZStack{
//                            Path(){ path in
//                                path.addLines([
//                                              CGPoint(x: 40, y: 0),
//                                              CGPoint(x: 0, y: 40),
//                                              CGPoint(x: 40, y: 80),
//                                              CGPoint(x: 80, y: 40),
//                                              CGPoint(x: 40, y: 0)
//                                           ])
//                            }
////                            .stroke(lineWidth: 2)
//                            .fill(crystals[index].clear ? Color.cyan: Color.clear)
//                            Path(){ path in
//                                path.addLines([
//                                              CGPoint(x: 40, y: 0),
//                                              CGPoint(x: 0, y: 40),
//                                              CGPoint(x: 40, y: 80),
//                                              CGPoint(x: 80, y: 40),
//                                              CGPoint(x: 40, y: 0)
//                                           ])
//                            }
//                            .stroke(lineWidth: 3)
//                            .fill(Color.white)
//                        }
//                        .frame(width: 100)
//                        .padding(20)
//                        Text(crystals[index].name)
//                            .frame(height: 100)
//                            .fixedSize(horizontal: false, vertical: true)
//                            .font(.system(size: 40,weight: .semibold))
//                            .foregroundColor(Color.primary)
//                        Spacer()
//        
//                    }
//                    .contentShape(Rectangle()) 
//                    .onTapGesture{
//                        crystals[index].clear.toggle()
//                    }
//                    .padding(.all, 10)
//                    .frame(maxWidth: UIScreen.main.bounds.width / 3 * 2, minHeight: 120)
//                    .background(Color.white.opacity(0.3))
//                    .cornerRadius(10)
//                    .listRowBackground(Color.clear)
//                    .listRowSeparator(.hidden)
//                    .shadow(color: Color.black.opacity(0.16), radius: 3.0, x: .zero, y: 3.0)
//                }
//                .listStyle(.plain)
//                .frame(width: UIScreen.main.bounds.width / 3 * 2, height: UIScreen.main.bounds.height)
//                Spacer()
//            }.background(Color.blue)
////        }
////        .background(Color.blue)
//    }
//}
//
//struct listAntionView_Previews: PreviewProvider {
//    static var previews: some View {
//        listAntionView()
//    }
//}
//
//struct CrystalInformation{
//    var clear:Bool = false
//    var name:String = ""
//    var location:CGPoint!    
//}
