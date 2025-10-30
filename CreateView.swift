import Foundation
import SwiftUI

struct CreateView:View{
    
    let projectName:String
    
    @State private var isSelected:[Bool] = [true,false,false,false]
    static var nowSelected = 0
    static var onTrashFlag = false
    @State private var isLarge: Bool = false
    
    var tapGesture:some Gesture {
        
        @State var selectedNumber:Int
        
        return TapGesture()
            .onEnded {
                
            }
    }
    
    var body: some View{
        ZStack{
//            EditingView()
            VStack{
//                HStack{
//                    Button(action: {
//                        
//                    }){
//                        Text("home")
//                            .font(.system(size: 35))
//                            .frame(width: 150,height: 60)
//                            .background(Color.black)
//                            .foregroundColor(Color.white)
//                            .cornerRadius(20)
//                            .padding(.leading,30)
//                    }
//                    Spacer()
//                    Button(action: {
//                        
//                    }){
//                        Text("save")
//                            .font(.system(size: 35))
//                            .frame(width: 150,height: 60)
//                            .background(Color.black)
//                            .foregroundColor(Color.white)
//                            .cornerRadius(20)
//                            .padding(.trailing,30)
//                    }
//                }
//                .padding(.top,50)
                Spacer()
                ZStack{
                    RoundedRectangle(cornerRadius: 20)
                        .frame(width:UIScreen.main.bounds.width - 100 ,height: 150)
                        .foregroundColor(Color.gray)
                    
                    HStack{
                        Spacer()
                        Rectangle()
                            .frame(width: 100,height: 100)
                            .onTapGesture {
                                isSelected = [false,false,false,false]
                                isSelected[0] = true
                                CreateView.nowSelected = 0
                             }
                            .foregroundColor(isSelected[0] ? Color.blue :Color.black)
                        Spacer()
                        Rectangle()
                            .frame(width: 100,height: 100)
                            .onTapGesture {
                                isSelected = [false,false,false,false]
                                isSelected[1] = true
                                CreateView.nowSelected = 1
                             }
                            .foregroundColor(isSelected[1] ? Color.blue :Color.black)
                        Spacer()
                        Rectangle()
                            .frame(width: 100,height: 100)
                            .onTapGesture {
                                isSelected = [false,false,false,false]
                                isSelected[2] = true
                                CreateView.nowSelected = 2
                             }
                            .foregroundColor(isSelected[2] ? Color.blue :Color.black)
                        Spacer()
                        Rectangle()
                            .frame(width: 100,height: 100)
                            .onTapGesture {
                                isSelected = [false,false,false,false]
                                isSelected[3] = true
                                CreateView.nowSelected = 3
                             }
                            .foregroundColor(isSelected[3] ? Color.blue :Color.black)
                        Spacer()
                        
                    }
                }
            }
        }
    }
    
}
//
//@available(iOS 16.0, *)
//struct ContentView:View{
//    
//    var body: some View{
//        ZStack{
//            Rectangle()
//                .fill()
//                .frame(width:UIScreen.main.bounds.width * 2 / 3 ,height: UIScreen.main.bounds.width * 2 / 3)
//                .onTapGesture{ location in
//                    CrystalView(cgPoint: CGPoint(x: location.x, y: location.y))
//                }
//        }
//    }
//}

//struct CrystalView: View {
//    var cgPoint:CGPoint
//    
//    var body: some View {
//        GeometryReader{ geometry in
//            Rectangle()
//                .frame(width: 100,height: 100)
//                .position(x:cgPoint.x,y: cgPoint.y)
//                .background(Color.red)
//        }
//
//    }
//}

//@available(iOS 16.0, *)
struct CreateView_Previews: PreviewProvider {
    static var previews: some View {
        CreateView(projectName: "aa")
    }
}


