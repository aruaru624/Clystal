import SwiftUI
import AVFoundation
import Lottie

enum ViewPath {
    case pathA
}

@available(iOS 17.0, *)
struct HomeView: View {
    @State var toWalk = false
    @State var toPreparing = false
    @State private var isPresented = false
    @State private var toHomeEdit = false
    @State private var text = ""
    @State private var path:[String] = []
    
    @ObservedObject var shapamodel = shapeModel()
    
    @State var bgm = Sound("Towards_the_Future")
    
    let decideButton = Sound("決定ボタンを押す2")
    
    let columns: [GridItem] = [GridItem(.adaptive(minimum: 200, maximum: 250))]
    
    init(){
        bgm.playLoop()
    }
    
    var body: some View {
            NavigationStack{
                ZStack{
                    Color.black
                        .edgesIgnoringSafeArea(.all)
                    LazyVGrid(columns: columns, spacing: 5) {
                        ForEach(shapamodel.data, id: \.self){ data in
                            if let uiImage = UIImage(data: data.imagedata) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width:200,height: 200)
//                                        .background(.blue)
                            }
                        }
                    }
//                    }

                    VStack {
//                        Text("Crystal")
//                            .font(.custom("Krona One", size:90))
                        Image(uiImage: UIImage(named: "logo")!)
                            .resizable()
                            .frame(width: 700,height: 300)
                            .aspectRatio(contentMode: .fill)
                        
                        Text("Don’t Leave things behind")
                            .font(.system(size: 50,weight: .heavy,design: .rounded))
                            .foregroundStyle(.white)
                        Button(action:{
                            toPreparing = true
                            decideButton.play()
//                            bgm.stop()
                        }){
                            Text("Start preparing")
                                .fontWeight(.semibold)
                                .font(.system(size:24))
                                .frame(width: 400, height: 70)
                                .foregroundColor(Color(.white))
                                .background(LinearGradient(gradient: Gradient(colors: [Color("ButtonGradF"), Color("ButtonGradE")]), startPoint: /*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/, endPoint: /*@START_MENU_TOKEN@*/.trailing/*@END_MENU_TOKEN@*/))
                                .cornerRadius(10)
                                .padding(5)

                        }
                        Button(action:{
//                            isPresented = true
                            toWalk = true
//                            bgm.stop()
                            decideButton.play()

                            //                    path.append("a")
                        }){
                            Text("How to use this app")
                                .fontWeight(.semibold)
                                .font(.system(size:24))
                                .frame(width: 400, height: 70)
                                .foregroundColor(Color(.white))
                                .background(LinearGradient(gradient: Gradient(colors: [Color("ButtonGradF"), Color("ButtonGradE")]), startPoint: /*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/, endPoint: /*@START_MENU_TOKEN@*/.trailing/*@END_MENU_TOKEN@*/))
                                .cornerRadius(10)
                                .padding(5)
                        }
                        .sheet(isPresented: $toWalk){
                            walkThrough()
                        }
                        Text("Please use app in landscape mode.")
                            .fontWeight(.semibold)
                            .font(.system(size:10))
                            .frame(width: 400, height: 30)
                            .foregroundColor(.white)
                        
                        NavigationLink(destination: preparingView(bgm: $bgm),isActive: $toPreparing){
                            EmptyView()
                        }
                    }
                }
            }
            .onAppear(){
                shapamodel.data = DatabaseManager.shared.getShapes()
                // 縦画面固定
//                AppDelegate.orientationLock = UIInterfaceOrientationMask.landscape
            }
        
    }
    
}

@MainActor
class shapeModel: ObservableObject{
    
//    @Published var rooms:[Room] = []
//    @Published var feched:Bool = false
    
    @Published var isShownDialog: Bool = false
    @Published var data: [ShapeData] = []

       
       init() {
           self.data = DatabaseManager.shared.getShapes()
           print(data)
       }
}

struct walkThrough:View {
    @State var nowPage = 0
    @State var maxPage = 6
    var body: some View {
        ZStack{
            VStack{
                Image("logo")
                    .resizable()
                    .scaledToFit()
//                    .frame(width:100,height: 100)
                Text("This app helps you ")
                    .font(.system(size: 30,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                    .padding(20)
                Text("to never to forget somethings.")
                    .font(.system(size: 30,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                    .padding(20)
            }
            .opacity(nowPage == 0 ? 1 : 0)
            VStack{
                Text("Only two steps.")
                    .font(.system(size: 40,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                Text("1. mark your belongings ")
                    .font(.system(size: 30,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                    .padding(10)
                Text(" on the house map as 'crystals'.")
                    .font(.system(size: 30,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                    .padding(20)
                Text("2. gather your 'crystals'")
                    .font(.system(size: 30,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                    .padding(10)
                Text(" on the map while they’re preparing.")
                    .font(.system(size: 30,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)
                    .padding(20)
            }
            .opacity(nowPage == 1 ? 1 : 0)
            VStack{
                Image("開発メモ-16")
                    .resizable()
                    .scaledToFit()
            }
            .opacity(nowPage == 2 ? 1 : 0)
            VStack{
                Image("開発メモ-17")
                    .resizable()
                    .scaledToFit()
            }
            .opacity(nowPage == 3 ? 1 : 0)
            VStack{
                Image("開発メモ-18")
                    .resizable()
                    .scaledToFit()
            }
            .opacity(nowPage == 4 ? 1 : 0)
            VStack{
                Image("開発メモ-19")
                    .resizable()
                    .scaledToFit()
            }
            .opacity(nowPage == 5 ? 1 : 0)
            VStack{
                Text("Good luck!")
                    .font(.system(size: 50,weight: .heavy,design: .rounded))
                    .foregroundStyle(.primary)

            }
            .opacity(nowPage == 6 ? 1 : 0)

//
//           
                
            HStack{
                Button(action: {
                    if(nowPage > 0){
                        nowPage -= 1
                    }
                }){
                    Image(systemName: "arrowshape.left")
                        .foregroundStyle(.primary)
                        .frame(width:100,height:100)
                        .background(.cyan)
                        .clipShape(Circle())
                }
                Spacer()
                Button(action: {
                    if(nowPage < maxPage ){
                        nowPage += 1
                    }
                }){
                    Image(systemName: "arrowshape.right")
                        .foregroundStyle(.primary)
                        .frame(width:100,height:100)
                        .background(.cyan)
                        .clipShape(Circle())
                }
            }
        }
    }
}

struct LottieView: UIViewRepresentable {
    var name: String
    var animationView = LottieAnimationView()
    
    func makeUIView(context: UIViewRepresentableContext<LottieView>) -> UIView {
        let view = UIView(frame: .zero)
        // 表示したいアニメーションのファイル名
        animationView.animation = LottieAnimation.named(name)
        // 比率
        animationView.contentMode = .scaleAspectFit
        // ループモード
        animationView.loopMode = .loop
        animationView.play()
        animationView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(animationView)
        NSLayoutConstraint.activate([
            animationView.heightAnchor.constraint(equalTo: view.heightAnchor),
            animationView.widthAnchor.constraint(equalTo: view.widthAnchor)
        ])
        return view
    }
    func updateUIView(_ uiView: UIView, context: UIViewRepresentableContext<LottieView>) {
    }
}
