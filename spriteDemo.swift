import SpriteKit
import SwiftUI
import UIKit
import RealmSwift
import Combine
import AudioToolbox
import Lottie

//import Spritek
//import Algorithms


class Timemodel:ObservableObject{
    @Published var nowDate = Date()
    @Published var dateText = ""
    @Published var dateFormatter = DateFormatter()
    @Published var time:Int = 0
    @Published var timerOn = false

    init() {
        dateFormatter.dateFormat = "YYYY/MM/dd(E) \nHH:mm:ss"
        dateFormatter.locale = Locale(identifier: "ja_jp")
    }
}

class bgmmodel:ObservableObject{
    @Published var bgm = Sound("Runners_High")
    
    init(){
        bgm.playLoop()
    }
    
    func stop(){
        bgm.stop()
    }
}
@available(iOS 17.0, *)
struct SpriView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    var delegate: DismissHandlerDelegate?
        
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @StateObject var timer = Timemodel()
    
    @StateObject var bgms = bgmmodel()
    
//    @Binding var path:[String] 
    
    @State var clearCount = 0
    
    @State var onRoomFlag = true
    
    @Binding var crystals:[CrystalInformation]
    @Binding var floors:[FloorInformation]
    
    @State var bridgeBlocks:[bridgeBlockShapheNode] = []
    
    @State var human:SKSpriteNode = SKSpriteNode()
    
    @State var bridgeWidth:Float = 0.0
    
    @State var timeText:String = ""
    
    @State private var isHidden = false
    
    @State var colorSer:[RectSet] = []
    
    @State var finish = false
    @State var animate = false
    
    @State var colors:[CGColor] = []
    
    @State var startt = false
    
    @State var stopWatch:AnyCancellable = AnyCancellable({})
    
    @State var getSound = Sound("ピーン")
    
    private let fbGenerator = UINotificationFeedbackGenerator()
    
    var body: some View {
            ZStack(alignment: .bottom){
                Color.black
                    .edgesIgnoringSafeArea(.all)
                HStack(alignment: .top,spacing: 0){
                    ForEach(Array($colorSer.enumerated()), id: \.offset) { offset,index in
                        Rectangle()
                            .fill(colorSer[offset].color)
                            .frame(width:UIScreen.main.bounds.width / CGFloat(crystals.count),height:colorSer[offset].height )
                            .onAppear(){
                                withAnimation(.bouncy(duration: 0.4)){
                                    self.colorSer[offset].height = UIScreen.main.bounds.height
                                    
                                } completion:{
//                                    UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
                                    startt.toggle()
//                                    fbGenerator.notificationOccurred(.success)
                                    
                                }
                                
                            }
                            .sensoryFeedback(.impact(weight: .heavy), trigger: startt)
                        }
                    Spacer()
                    }
                

                HStack{
                    VStack{
                        Button(action:{

                            if !timer.timerOn{
                                self.stopWatch = Timer.publish(every: 1, on: .main, in: .default)
                                    .autoconnect()
                                    .sink { _ in
                                        timer.time += 1
                                        print(timer.time)
                                    }
//                                }
                              
                            }else{
//                                timer.
                                stopWatch.cancel()
                              
                            }
                            timer.timerOn.toggle()
                        }){
                            Text(timer.timerOn ? "Pause" : "Start")
                                .fontWeight(.semibold)
                                .font(.system(size:24))
                                .frame(width: 200, height: 70)
                                .foregroundColor(Color(.white))
                                .background(.cyan)
                                .cornerRadius(10)
    //                            .clipShape(Circle())
                        }
                        Button(action:{
    //                        isHidden = true
                            bgms.stop()

                            dismiss()
                        }){
                            Text("Home")
                                .fontWeight(.semibold)
                                .font(.system(size:24))
                                .frame(width: 200, height: 70)
                                .foregroundColor(Color(.white))
                                .background(.cyan)
                                .cornerRadius(10)
    //                            .clipShape(Circle())
                        }
                    }
                    VStack{
                        Text("\(timer.time / 60)min" + " " + "\(timer.time % 60)s")
//                            .frame(wi)
                            .font(.system(size: 60))
                            .foregroundStyle(.white)
                        ZStack{
                            Image(uiImage: UIImage(named: "moblieFrame_hand_back")!)
                                .resizable()
                                .frame(width: UIScreen.main.bounds.height / 3 * 2, height: UIScreen.main.bounds.height / 3 * 2)
                                .scaledToFit()
                            GeometryReader{ _ in
                                if onRoomFlag {
                                    SpriteView(scene: RoomScene(size: CGSize(width: UIScreen.main.bounds.height / 3 * 2, height: UIScreen.main.bounds.height / 3 * 2), crystals: $crystals, floors: $floors, clearcount: $clearCount,bridgeBlocks: $bridgeBlocks,human: $human, bridthwidth: $bridgeWidth, colorset: $colorSer,finish: $finish,colors:$colors, stopwatch: $stopWatch,bgm:$bgms.bgm,getsound:$getSound))
                                } else {
                                    listAntionView(mycrystals: $crystals, parentFunction: changeBlock(flag:number:))
                                }
                            }
                            .frame(width: UIScreen.main.bounds.height / 3 * 2, height: UIScreen.main.bounds.height / 3 * 2)
                            Button(action:{
                                isHidden = true
                                if !timer.timerOn{
                                    self.stopWatch = Timer.publish(every: 1, on: .main, in: .default)
                                        .autoconnect()
                                        .sink { _ in
                                            timer.time += 1
                                        }
                                    timer.timerOn.toggle()
                                }
                                
                                //                    path.append("a")
                            }){
                                Text("START")
                                    .fontWeight(.heavy)
                                    .font(.system(size:40))
                                    .frame(width: 300, height: 300)
                                    .foregroundStyle(Color.white)
                                    .background(LinearGradient(gradient: Gradient(colors: [Color("ButtonGradF"), Color("ButtonGradE")]), startPoint: /*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/, endPoint: /*@START_MENU_TOKEN@*/.trailing/*@END_MENU_TOKEN@*/))
                                    .clipShape(Circle())
//                                    .formStyle(.white)
//                                    .foregroundColor(Color(.white))
    //                                .cornerRadius(10)
                                    
                            }

                            .opacity(isHidden ? 0 : 1)
                            
                            
                        }
                    }
                    VStack{
                        Button(action:{
    //                        isHidden = true
                            onRoomFlag.toggle()
                        }){
                            Text(onRoomFlag ? "List" :"Map" )
                                .fontWeight(.semibold)
                                .font(.system(size:24))
                                .frame(width: 200, height: 70)
                                .foregroundColor(Color(.white))
                                .background(.cyan)
                                .cornerRadius(10)
    //                            .clipShape(Circle())
                        }
                    }
                }
                .onChange(of: animate){
                    withAnimation(.bouncy(duration: 1)){
//                        self.colorSer[offset].height = UIScreen.main.bounds.height
                        
                    } completion:{
                        
                    }
                }
                EndView(colors: $colors,f: $finish,ani:$animate)
                    .opacity(finish ? 1 : 0)
                VStack{
                    VStack{
//                        Spacer()
                        Text("ClEAR")
//                            .padding(.top,100)
//                            .padding(.top,50
                            .font(.system(size: 50, weight: .black, design: .monospaced))
                            .foregroundColor(.cyan)
                            .padding(20)
                        Text("Record : \(timer.time / 60)min" + " " + "\(timer.time % 60)s")
                            .font(.system(size: 30, weight: .black, design: .monospaced))
                            .foregroundColor(.cyan)
                            .padding(10)
//                        Spacer()
                    }
                    .frame(width:400,height:  200)
                    .background(
                        RoundedRectangle(cornerRadius: 30)
                            .foregroundStyle(Color.init(red: 0.92, green: 0.93, blue: 0.94))
                            // 上側の凸をshadowで表現
                            .shadow(color: .white, radius: 10, x: -7, y: -7)
                            // 下側の凸をshadowで表現
                            .shadow(color: Color.init(white: 0.8, opacity: 1), radius: 10, x: 7, y: 7)
//                            .padding(.top,50)
                    )
                    .padding(50)
                    Spacer()
                    Button("Home"){
                        let realm = try! Realm()
                        var savingColorSets:[ColorSet] = []
                        for item in colors{
                            let colors = ColorSet()
                            colors.red = item.components![0]
                            colors.blue = item.components![2]
                            colors.green = item.components![1]
                            savingColorSets.append(colors)
                        }
                        let clearmap = ClearMap()
                        clearmap.colorset.append(objectsIn: savingColorSets)
                        clearmap.level = DatabaseManager.shared.getlevelData().level
                        let nowcolorset = NowColorset()
                        nowcolorset.colorset.append(objectsIn: savingColorSets)
                        nowcolorset.level = DatabaseManager.shared.getlevelData().level
                        try! realm.write {
                            realm.add(clearmap)
                            realm.add(nowcolorset)
                            print(clearmap)
                        }
                        dismiss()
                        
                    }
                    .frame(width:200,height:  50)
                    .font(.system(size: 25, weight: .semibold, design: .monospaced))
                            .foregroundColor(.gray)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 30)
                                    .foregroundStyle(Color.init(red: 0.92, green: 0.93, blue: 0.94))
                                    // 上側の凸をshadowで表現
                                    .shadow(color: .white, radius: 10, x: -7, y: -7)
                                    // 下側の凸をshadowで表現
                                    .shadow(color: Color.init(white: 0.8, opacity: 1), radius: 10, x: 7, y: 7)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(.gray, lineWidth: 0)
                            )
                    .padding(.bottom,100)
                }
                .opacity(animate ? 1 : 0)
            }
            .onDisappear { self.delegate?.handleDismiss() }
        }
    
    
    
    func changeBlock(flag:Bool ,number:Int){
        if flag {
            print("asgas")
            clearCount += 1
            colorSer.append(RectSet(color: Color(red:Double.random(in: 0...1), green: Double.random(in: 0...1), blue: Double.random(in: 0...1)), height: 0))
            getSound.play()
            
        }else{
            clearCount -= 1
            colorSer.removeLast()
        }
        if clearCount >= crystals.count{
            for item in colorSer{
                colors.append(UIColor(item.color).cgColor)
            }
            print(colors)
            finish = true
            bgms.stop()
            stopWatch.cancel()
        }
    }
    
}

struct EndView: UIViewRepresentable {
    
//    let url: String
    @Binding var colors:[CGColor]

    @Binding var f:Bool
    
    @Binding var ani:Bool
    
    @State var fl = false
    
//    var animationView:LottieAnimationView?
    
    func makeUIView(context: Context) -> UIView {
        let uiview = UIView(frame: CGRect(x: 0, y: 0, width:UIScreen.main.bounds.width, height: UIScreen.main.bounds.height))
        return uiview
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        print("aa")
        if f && !fl{
            let blurEffect = UIBlurEffect(style: .regular)

                   // ぼかし効果を設定したUIVisualEffectViewのインスタンスを生成
            let blurEffectView = UIVisualEffectView(effect: blurEffect)

                   // ぼかし効果Viewのframeをviewのframeに合わせる
            blurEffectView.frame = uiView.frame

                   // viewにぼかし効果viewを追加
            uiView.addSubview(blurEffectView)
            let grad =  CAGradientLayer()

            
            let miniview = UIView(frame:CGRect(center:CGPoint(x: uiView.bounds.midX, y: 0) , size:CGSize(width: 200, height: 200)))
            miniview.backgroundColor = .green
            miniview.layer.cornerRadius = 100
            miniview.clipsToBounds = true
            grad.frame = miniview.frame
            grad.startPoint = CGPoint.init(x: 0.5, y: 1)
            grad.endPoint = CGPoint.init(x: 0.5, y:0)
            grad.colors = colors

            uiView.layer.insertSublayer(grad, at: 1)
            
    //        uiView.addSubview(miniview)
    //        miniview.layer.insertSublayer(grad, at: 1)
            uiView.backgroundColor = .clear

            uiView.addSubview(miniview)
            
            grad.frame = miniview.bounds
            grad.cornerRadius = miniview.bounds.midY
            miniview.layer.insertSublayer(grad, at: 2)
//            UIView.transition(with: miniview, duration: 1.0, options: [.transitionFlipFromLeft], animations: nil, completion: nil)
            UIView.animate(withDuration: 1, delay: 0.0, options:.curveEaseIn, animations: {
                miniview.frame = CGRect(center: CGPoint(x:  UIScreen.main.bounds.width / 2, y:  UIScreen.main.bounds.height / 2), size: CGSize( width:200, height: 200))
                grad.frame = miniview.bounds
                
//                grad.frame = CGRect(center: CGPoint(x:  UIScreen.main.bounds.width / 2, y:  UIScreen.main.bounds.height / 2), size: CGSize( width:200, height: 200))

                }) { _ in
    //                self.removeFromSuperview()
    //                button.isHidden = false
                    var  animationView = LottieAnimationView()
                      
                    animationView.animation = LottieAnimation.named("Animation - 1708874212345")
                    // 比率
                    animationView.contentMode = .scaleAspectFit
                    // ループモード
                    animationView.loopMode = .playOnce
                    animationView.play()
                    animationView.translatesAutoresizingMaskIntoConstraints = false
                    uiView.addSubview(animationView)
                    NSLayoutConstraint.activate([
                        animationView.heightAnchor.constraint(equalTo: uiView.heightAnchor),
                        animationView.widthAnchor.constraint(equalTo: uiView.widthAnchor)
                    ])
                    let sucesssound = Sound("ピーン")

                    sucesssound.play()
//                    uiView.addSubview(animationView)
                      
                      // 6. Play animation
                      
//                    animationView.play()
                    ani = true
                    fl = true
                    print(ani)
                    
                }
        }
        

    }
}

//class BridgeScene: SKScene , ObservableObject {
//    
//    
//    @Binding var mycrystals:[CrystalInformation]
//    
//    @Binding var clearCount:Int
//    
//    @Binding var bridgeBlocks:[bridgeBlockShapheNode]
//    
//    @Binding var human:SKSpriteNode
//    
//    
//    
//    private var leftNode : SKSpriteNode?
//    private var rightNode : SKSpriteNode?
//    
//    var bridgeWidth = 0.0
//    @Binding var blockWidth:Float
//    var blockInerWidth = 0.0
//    
//    
////
//    init(size:CGSize,crystals:Binding<[CrystalInformation]>,clearcount:Binding<Int>,bridgeBlocks:Binding<[bridgeBlockShapheNode]>,human:Binding<SKSpriteNode>,bridgewidth:Binding<Float>){
//        _mycrystals = crystals
//        _clearCount = clearcount
//        _bridgeBlocks = bridgeBlocks
//        _human = human
//        _blockWidth = bridgewidth
//        
//        super.init(size: size)
//    
//    }
//    
//    required init?(coder aDecoder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    override func didMove(to view: SKView) {
//        backgroundColor = .black
//        let text = SKLabelNode(text: "First")
//        text.position = view.center
//        addChild(text)
//        leftNode = SKSpriteNode(color: .cyan, size: CGSize(width: 100, height: 100))
//        rightNode = SKSpriteNode(color: .cyan, size: CGSize(width: 100, height: 100))
//        leftNode?.position = CGPoint(x: 50, y:(self.view?.bounds.height)! - 300)
//        rightNode?.position = CGPoint(x: (self.view?.bounds.width)! - 50, y: (self.view?.bounds.height)! - 300)
//        
//        setup_bridge()
//        setup_charactor()
//        
//    }
//    
//    func setup_bridge(){
//        leftNode!.physicsBody = .init(rectangleOf: leftNode!.size)
//        leftNode!.physicsBody?.isDynamic = false
//        rightNode!.physicsBody = .init(rectangleOf: rightNode!.size)
//        rightNode!.physicsBody?.isDynamic = false
//        self.addChild(leftNode!)
//        self.addChild(rightNode!)
//        
//        bridgeWidth = UIScreen.main.bounds.width - leftNode!.size.width - rightNode!.size.width
//        
//        blockWidth = Float(bridgeWidth/CGFloat(mycrystals.count))
//        blockInerWidth = bridgeWidth/CGFloat(mycrystals.count) / 2
//        
//        for i in 0..<mycrystals.count {
//            let block = bridgeBlockShapheNode(num: i, width: blockInerWidth)
//            block.position = CGPoint(x: leftNode!.size.width + CGFloat(blockWidth) * (0.5 + CGFloat(i)), y: leftNode!.position.y)
//            self.addChild(block)
//            bridgeBlocks.append(block)
//        }
//        
//        
//    }
//
//    func setup_charactor(){
//        let texture = SKTexture(image: UIImage(systemName: "figure.stand")!)
//        human = SKSpriteNode(texture: texture)
//        human.name = "human"
//        human.size = CGSize(width: 50, height: 50)
//        human.physicsBody = .init(rectangleOf: human.size)
//        human.position = CGPoint(x: (self.leftNode?.position.x)!, y: (leftNode?.position.y)! + (leftNode?.size.height)! / 2 + 25)
//        human.physicsBody?.allowsRotation = false
//        human.physicsBody?.friction = 1.0
//        self.addChild(human)
//    }
//
////
//}


class RoomScene:SKScene , ObservableObject{
    
    @Binding var colorSer:[RectSet]
    
    @Binding var mycrystals:[CrystalInformation]
    
    @Binding var floors:[FloorInformation]
    
    @Binding var clearCount:Int
    
    @Binding var bridgeBlocks:[bridgeBlockShapheNode]
    
    @Binding var human:SKSpriteNode
    
    @Binding var bridgeWidth:Float
    
    @Binding var finish:Bool

    @Binding var colors:[CGColor]
    
    @Binding var stopWatch:AnyCancellable
    
    @Binding var bgms:Sound
    
    @Binding var getsound : Sound
    
    init(size:CGSize,crystals:Binding<[CrystalInformation]>,floors:Binding<[FloorInformation]>,clearcount:Binding<Int>,bridgeBlocks:Binding<[bridgeBlockShapheNode]>,human:Binding<SKSpriteNode>,bridthwidth:Binding<Float>,colorset:Binding<[RectSet]>,finish:Binding<Bool>,colors:Binding<[CGColor]>,stopwatch:Binding<AnyCancellable>,bgm:Binding<Sound>,getsound:Binding<Sound>){
        _mycrystals = crystals
        _clearCount = clearcount
        _bridgeBlocks = bridgeBlocks
        _human = human
        _bridgeWidth = bridthwidth
        _colorSer = colorset
        _finish = finish
        _colors = colors
        _floors = floors
        _stopWatch = stopwatch
        _bgms = bgm
        _getsound = getsound
        super.init(size: size)
//        print(_clearCount)
//        let uiview = UIView(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height:  UIScreen.main.bounds.width))
//        var image = SKSpriteNode(imageNamed: "mobileFrame_hand")
//        image.size = CGPoint(x: UIScreen.main.bounds.width, y: UIScreen.main.bounds.width)
//        self.addChild(image)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    

    override func didMove(to view: SKView) {
        backgroundColor = .clear
        let backView = SKSpriteNode(imageNamed: "moblieFrame_hand_back")
        backView.position = CGPointMake( (self.view?.bounds.midX)!, (self.view?.bounds.midY)!)
        backView.size = (self.view?.bounds.size)!
        addChild(backView)
//        let text = SKLabelNode(text: "First")
//        text.position = view.center
//        addChild(text)
        
        setup_floor()

        setup_crystals()
 
        
    }
    
    func setup_crystals(){
        for i in 0..<mycrystals.count {
            let cry = crystalShapeNode(projectName: mycrystals[i].name, num: i)
            cry.position = self.convertPoint(fromView: CGPoint(x: mycrystals[i].location.x / 3 * 2, y: mycrystals[i].location.y / 3 * 2))
            print(cry.position)
            cry.flag = mycrystals[i].clear
            cry.flagToFill()
            print(cry.position)
            self.addChild(cry)
            let label = SKLabelNode(fontNamed: UIFont.boldSystemFont(ofSize: 25).fontName)
            label.text = mycrystals[i].name
//            label.fontName
            label.position = CGPoint(x: cry.position.x, y: cry.position.y + cry.frame.size.height / 2 + 10 )
//            label.fontSize = 25
            label.fontColor = .black
            self.addChild(label)
        }
    }
    
    func touchDown(atPoint pos : CGPoint) {
//        if let n = self.spinnyNode?.copy() as! SKShapeNode? {
//            n.position = pos
//            n.strokeColor = SKColor.green
//            self.addChild(n)
//        }
    }
    
    func touchMoved(toPoint pos : CGPoint) {
//        if let n = self.spinnyNode?.copy() as! SKShapeNode? {
//            n.position = pos
//            n.strokeColor = SKColor.blue
//            self.addChild(n)
//        }
    }
    
    func touchUp(atPoint pos : CGPoint) {
//        if let n = self.spinnyNode?.copy() as! SKShapeNode? {
//            n.position = pos
//            n.strokeColor = SKColor.red
//            self.addChild(n)
//        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        
    }
//    var parentFunction: (Bool,Int) -> Void
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        let touch = touches.first
        let touchedPos = touch?.location(in: self)
        if let node = self.atPoint(touchedPos!) as? crystalShapeNode{

            mycrystals[node.myNum].clear.toggle()
            if node.changeFlag() {
                print("asgas")
                clearCount += 1
                colorSer.append(RectSet(color: Color(red:Double.random(in: 0...1), green: Double.random(in: 0...1), blue: Double.random( in: 0...1)), height: 0))
                getsound.play()
//                self.parentFunction(mycrystals[index].clear,index)
                if clearCount >= mycrystals.count{
                    for item in colorSer{
                        colors.append(UIColor(item.color).cgColor)
                    }
                    print(colors)
                    finish = true
                    stopWatch.cancel()
                    bgms.stop()
                }
            }else{
                clearCount -= 1
                colorSer.removeLast()

                
            }

            
        }
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
//        for t in touches { self.touchUp(atPoint: t.location(in: self)) }
    }
    
    
    override func update(_ currentTime: TimeInterval) {
        // Called before each frame is rendered
    }
    
    func setup_floor(){
        print(floors)
        for item in floors{
            let texture = SKTexture(image: UIImage(data: item.imagedata!)!)
//            let square = SKShapeNode(rectOf: CGSizeMake(item.width / 3 * 2, item.height / 3 * 2))
            let square = SKSpriteNode(texture: texture, size: CGSize(width: item.width / 3 * 2, height: item.height / 3 * 2))
//            square.fillTexture = texture
            
            square.position = self.convertPoint(fromView: CGPoint(x: item.locationX / 3 * 2, y: item.locationY / 3 * 2))
            
//            square.fillColor = UIColor.blue
            
//            square.addChild(texture)
            
            let label = SKLabelNode(text:item.name)
            label.position = CGPoint(x: square.position.x, y: square.position.y)
            label.fontSize = 40
            label.fontColor = .black
            self.addChild(label)
            
            self.addChild(square)
            
        }
    }
}

class bridgeBlockShapheNode:SKShapeNode{
    
    var flag = false
    var myNum = 0
    
    override init(){
        super.init()
    }
    
    convenience init(num:Int ,width:CGFloat) {
        self.init(rectOf: CGSize(width: width, height: 50))
        self.fillColor = .clear
        self.strokeColor = SKColor.red
        self.lineWidth = 5
        self.physicsBody = .init(rectangleOf:CGSize(width: self.frame.width, height: self.frame.height))
        self.physicsBody?.isDynamic = false
        self.physicsBody?.friction = 1.0
        myNum = num
    }
    
    func SetTexture(){
        flag.toggle()
        print(flag)
        if(flag){
            self.fillColor = .white
        }else{
            self.fillColor = .clear
        }
    }
    
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

class crystalShapeNode:SKShapeNode{
    
    let length: CGFloat = 100
    
    var myNum = 0
    
    override init() {
        super.init() // 親クラスから継承
    }

        // とりあえず、Xcodeの「改善提案」で入力されるコードをそのまま使っています。
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    convenience init(projectName:String,num:Int) {
        let length: CGFloat = 50
        
        var points = [CGPoint(x: 0.0, y:-length / 2.0),
                      CGPoint(x: length / 2.0, y: 0.0),
                      CGPoint(x: 0.0, y: length / 2.0),
                      CGPoint(x: -length / 2.0, y: 0.0),
                      CGPoint(x:0.0 , y:-length / 2.0)]
        self.init(points: &points, count: points.count)
        self.strokeColor = SKColor.cyan
        self.lineWidth = 3
        self.zRotation = Double.pi / 2
        self.position = CGPoint(x: UIScreen.main.bounds.midX, y: UIScreen.main.bounds.midY)
        self.glowWidth = 2.0
        myNum = num
        setupName(text: projectName)
    }
    
    func setupName(text:String){
//        let label = SKLabelNode(text: text)
//        label.position = CGPoint(x: self.position.x, y: self.position.y )
//        label.fontSize = 60
//        label.fontColor = .black
//        self.addChild(label)
    }
    
    var text = ""
    var flag = false
//    var tasks_con:Int

    func flagToFill(){
        if(flag){
            self.fillColor = .white
        }else{
            self.fillColor = .clear
        }
    }
    
    
    func changeFlag() -> Bool{
        flag.toggle()
        print(flag)
        flagToFill()
        self.run(SKAction.rotate(byAngle: CGFloat(Double.pi), duration: 0.3))
//        self.run(SKAction.sequence([SKAction.wait(forDuration: 0.5)]))
        return flag
    }

}

struct listAntionView: View {
    
    @Binding var mycrystals:[CrystalInformation]
    
    var parentFunction: (Bool,Int) -> Void
    
    var body: some View {
            HStack{
//                Spacer()
                List(mycrystals.indices, id: \.self) { index in
                    HStack() {
                        ZStack{
                            Path(){ path in
                                path.addLines([
                                              CGPoint(x: 20, y: 0),
                                              CGPoint(x: 0, y: 20),
                                              CGPoint(x:20, y: 40),
                                              CGPoint(x: 40, y: 20),
                                              CGPoint(x: 20, y: 0)
                                           ])
                                path.closeSubpath()
                            }
//                            .stroke(lineWidth: 2)
                            .fill(mycrystals[index].clear ? Color.cyan: Color.clear)
                            Path(){ path in
                                path.addLines([
                                              CGPoint(x: 20, y: 0),
                                              CGPoint(x: 0, y: 20),
                                              CGPoint(x: 20, y: 40),
                                              CGPoint(x: 40, y: 20),
                                              CGPoint(x: 20, y: 0)
                                           ])
                                path.closeSubpath()
                            }
                            .stroke(lineWidth: 3)
                            .fill(Color.white)
                        }
                        .frame(width: 100)
                        .padding(10)
                        Text(mycrystals[index].name)
                            .frame(height: 50)
                            .fixedSize(horizontal: false, vertical: true)
                            .font(.system(size: 40,weight: .semibold))
                            .foregroundColor(Color.primary)
                        Spacer()
        
                    }
                    .contentShape(Rectangle())
                    .onTapGesture{
                        mycrystals[index].clear.toggle()
                        self.parentFunction(mycrystals[index].clear,index)
                    }
                    .padding(.all, 10)
                    .background(Color.white.opacity(0.3))
                    .cornerRadius(10)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .shadow(color: Color.black.opacity(0.16), radius: 3.0, x: .zero, y: 3.0)
                }
                .listStyle(.plain)
                .frame(width: UIScreen.main.bounds.height / 3 * 2 , height: UIScreen.main.bounds.height / 3 * 2)
                .padding(.top , 10)
//                Spacer()
                
            }
    }
}

struct RectSet:Hashable{
    var color:Color = .clear
    var height:Double = 0.0
}

struct CrystalInformation{
    var clear:Bool = false
    var name:String = ""
    var location:CGPoint!
}

struct FloorInformation{
    var locationX : Double = 0.0
    var locationY : Double = 0.0
    var width:Double = 0.0
    var height:Double = 0.0
    var name : String = ""
    var imagedata : Data?
}
