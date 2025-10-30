import Foundation
import SwiftUI

// : MARK -  レベルが１から始まっていることに注意

struct levelZero:View {
    @Binding var colors:[[Color]]
    
    var body: some View {
        ForEach(0..<1){ i  in
            Circle()
                .fill(LinearGradient(gradient: Gradient(colors:(i < colors.count ? colors[i] : [Color.white])), startPoint: /*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/, endPoint: /*@START_MENU_TOKEN@*/.trailing/*@END_MENU_TOKEN@*/))
        }
    }
}

struct levelTwo:View {
    
    @Binding var colors:[[Color]]
    
    var body: some View {
        ForEach(0..<4){ i in
            ZStack{
                switch i{
                case 0:do {
                    Path { path in
                                path.move(to: CGPoint(x: 0, y: 0))
                                path.addLine(to: CGPoint(x: 0, y: 100))
                                path.addLine(to: CGPoint(x: 100, y: 100))
                                path.addLine(to: CGPoint(x: 100, y: 0))
                                path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 1:do {
                    Path { path in
                                path.move(to: CGPoint(x: 100, y: 0))
                                path.addLine(to: CGPoint(x: 100, y: 100))
                                path.addLine(to: CGPoint(x: 200, y: 100))
                                path.addLine(to: CGPoint(x: 200, y: 0))
                                path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 2:do {
                    Path { path in
                                path.move(to: CGPoint(x: 0, y: 100))
                                path.addLine(to: CGPoint(x: 0, y: 200))
                                path.addLine(to: CGPoint(x: 100, y: 200))
                                path.addLine(to: CGPoint(x: 100, y: 100))
                                path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 3:do {
                    Path { path in
                                path.move(to: CGPoint(x: 100, y: 100))
                                path.addLine(to: CGPoint(x: 100, y: 200))
                                path.addLine(to: CGPoint(x: 200, y: 200))
                                path.addLine(to: CGPoint(x: 200, y: 100))
                                path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                default: do{
                    Text("a")
                }
                }
            }
        }
    }
    
    
}

struct levelThree:View {
    
    @Binding var colors:[[Color]]
    
    var body: some View {
        ForEach(0..<7){ i in
            ZStack{
                switch i{
                case 0:do {
                    Path { path in
                            path.addArc(center: CGPoint(x: 100, y: 100),
                                       radius: 50,
                                       startAngle: Angle(degrees: 0),
                                       endAngle: Angle(degrees: 360),
                                       clockwise: true)
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 1:do {
                    Path { path in
                        path.addArc(center: CGPoint(x: 100, y: 25),
                                   radius: 25,
                                   startAngle: Angle(degrees: 0),
                                   endAngle: Angle(degrees: 360),
                                   clockwise: true)
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 2:do {
                    Path { path in
                        path.addArc(center: CGPoint(x: 100, y: 175),
                                   radius: 25,
                                   startAngle: Angle(degrees: 0),
                                   endAngle: Angle(degrees: 360),
                                   clockwise: true)
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 3:do {
                    Path { path in
                        path.addArc(center: CGPoint(x: 100 + 75 / 2 * 1.73, y: 100 - 75 / 2),
                                   radius: 25,
                                   startAngle: Angle(degrees: 0),
                                   endAngle: Angle(degrees: 360),
                                    clockwise: true)
                         
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                
                case 4:do {
                    Path { path in
                        path.addArc(center: CGPoint(x: 100 + 75 / 2 * 1.73, y: 100 + 75 / 2),
                                   radius: 25,
                                   startAngle: Angle(degrees: 0),
                                   endAngle: Angle(degrees: 360),
                                    clockwise: true)
                         
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 5:do {
                    Path { path in
                        path.addArc(center: CGPoint(x: 100 - 75 / 2 * 1.73, y: 100 - 75 / 2),
                                   radius: 25,
                                   startAngle: Angle(degrees: 0),
                                   endAngle: Angle(degrees: 360),
                                    clockwise: true)
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 6:do {
                    Path { path in
                        path.addArc(center: CGPoint(x: 100 - 75 / 2 * 1.73, y: 100 + 75 / 2),
                                   radius: 25,
                                   startAngle: Angle(degrees: 0),
                                   endAngle: Angle(degrees: 360),
                                    clockwise: true)
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                default: do{
                    Text("a")
                }
                }
            }
        }
    }
    
    
}

struct levelFour:View {
    
    @Binding var colors:[[Color]]
    
    var body: some View {
        ForEach(0..<8){ i in
            ZStack{
                switch i{
                case 0:do {
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: 100))
                        path.addLine(to: CGPoint(x: 200 / 3, y: 100))
                        path.addLine(to: CGPoint(x: 200 / 6, y: 50))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 1:do {
                    Path { path in
                        path.move(to: CGPoint(x: 100, y: 50))
                        path.addLine(to: CGPoint(x: 200 / 3, y: 100))
                        path.addLine(to: CGPoint(x: 200 / 6, y: 50))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 2:do {
                    Path { path in
                        path.move(to: CGPoint(x: 100, y: 50))
                        path.addLine(to: CGPoint(x: 200 / 3, y: 100))
                        path.addLine(to: CGPoint(x: 200 / 3 * 2, y: 100))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 3:do {
                    Path { path in
                        path.move(to: CGPoint(x: 100, y: 50))
                        path.addLine(to: CGPoint(x: 200 / 6 * 5, y: 50))
                        path.addLine(to: CGPoint(x: 200 / 3 * 2, y: 100))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                         
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                
                case 4:do {
                    Path { path in
                        path.move(to: CGPoint(x: 200, y: 100))
                        path.addLine(to: CGPoint(x: 200 / 6 * 5, y: 50))
                        path.addLine(to: CGPoint(x: 200 / 3 * 2, y: 100))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                         
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 5:do {
                    Path { path in
                        path.move(to: CGPoint(x: 100, y: 200))
                        path.addLine(to: CGPoint(x: 200 / 3, y: 100))
                        path.addLine(to: CGPoint(x: 0, y: 100))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 6:do {
                    Path { path in
                        path.move(to: CGPoint(x: 200 / 3, y: 100))
                        path.addLine(to: CGPoint(x: 100, y: 200))
                        path.addLine(to: CGPoint(x: 200 / 3 * 2, y: 100))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 7:do {
                    Path { path in
                        path.move(to: CGPoint(x: 200, y: 100))
                        path.addLine(to: CGPoint(x: 100, y: 200))
                        path.addLine(to: CGPoint(x: 200 / 3 * 2, y: 100))
//                        path.addLine(to: CGPoint(x: 100, y: 0))
                        path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                default: do{
                    Text("a")
                }
                }
            }
        }
    }
    
    
}


struct levelOne:View {
    
    @Binding var colors:[[Color]]
    
    var body: some View {
        ForEach(0..<2){ i in
            ZStack{
                switch i{
                case 0:do {
                    Path { path in
                                path.move(to: CGPoint(x: 0, y: 200))
                                path.addLine(to: CGPoint(x: 150, y: 200))
                                path.addLine(to: CGPoint(x: 75, y: 50))
//                                path.addLine(to: CGPoint(x: 100, y: 0))
                                path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                case 1:do {
                    Path { path in
                                path.move(to: CGPoint(x: 200, y: 200))
//                                path.move(to: CGPoint(x: 100, y: 0))
                                path.addLine(to: CGPoint(x: 140, y: 200))
                                path.addLine(to: CGPoint(x: 170, y: 100))
//                                path.addLine(to: CGPoint(x: 200, y: 0))
                                path.closeSubpath()
                        }
//                        .stroke(lineWidth: 1)
                        .fill(LinearGradient(colors: (i < colors.count ? colors[i] : [.white]), startPoint: UnitPoint(x: 0, y: 0), endPoint: UnitPoint(x: 1, y: 1)))
                        .frame(width: 200, height: 200)
                }
                default: do{
                    Text("a")
                }
                }
            }
        }
    }
    
    
}
