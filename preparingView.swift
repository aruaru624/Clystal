import SwiftUI
import RealmSwift
import CoreStore
import Combine

@available(iOS 17.0, *)
struct preparingView: View {
    
    @ObservedObject var roommodel = roomModel()
    
    @ObservedObject var makeshapeModel = MakeShapeModel()

//    @Binding var path:[String]
    
    let columns: [GridItem] = [GridItem(.adaptive(minimum: 200, maximum: 250),spacing: 5)]
    
    @State var choosedCrystals: [CrystalInformation] = []
    @State var choosedFloors:[FloorInformation] = []
    @State var crystals: [crystalView] = []
    @State var floors:[roomComponent] = []
    
    
    @State var flag = false
    
//    @State var colors:[Color]
    @State private var rect: CGRect = .zero
    
//    @State var f:[Bool] =
    @State var toCreate = false
    @State var isPresented = false
    @State var text = ""

//    @State var choosedst = -1
    
    @State var wrong = false
    
    @State var editFlog = false
    
    @State var changeStage = false
    
    @State var id = "none"
    
    @Binding var bgm : Sound
    
    @State var loadingFlag = false
    
    static func loadFont(name: String) {
        let font = Bundle.main.url(forResource: name, withExtension: nil)!
        CTFontManagerRegisterFontsForURL(font as CFURL, CTFontManagerScope.process, nil)
    }
//    let creator2 = IconCreator()
    
    
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.black
                    .edgesIgnoringSafeArea(.all)
                HStack{
                    ZStack{
                        Circle()
                            .fill(LinearGradient(gradient: Gradient(colors: [Color("ButtonGradF"), Color("ButtonGradE")]), startPoint: /*@START_MENU_TOKEN@*/.leading/*@END_MENU_TOKEN@*/, endPoint: /*@START_MENU_TOKEN@*/.trailing/*@END_MENU_TOKEN@*/))
                            .frame(width: 100,height: 100)
                            
                        Image(systemName: "plus")
                            .frame(width: 100,height: 100)
                            .scaledToFill()
                            .foregroundColor(.white)
                        Button(action:{
                            choosedCrystals.removeAll()
                            choosedFloors.removeAll()
                            floors.removeAll()
                            crystals.removeAll()
                            isPresented = true
                        }){
                            Circle()
                                .frame(width: 100,height: 100)
                                .foregroundColor(Color.clear)
                            
                        }
//                        .frame(width: 200,height: 200)
                    }
                    ScrollView{
                        LazyVGrid(columns:columns) {
                            ForEach(roommodel.data, id: \.self){ room in
                                ZStack{
                                    componentView(room: room)
                                        .onChange(of: roommodel.popoverFlag[roommodel.data.firstIndex(of:room)!]){
                                            choosedCrystals.removeAll()
                                            choosedFloors.removeAll()
                                            floors.removeAll()
                                            crystals.removeAll()
                                            for item in room.crystals {
                                                let cry = CrystalInformation(clear: false, name: item.name, location: CGPoint(x: item.locationX, y: item.locationY))
                                                choosedCrystals.append(cry)
                                                let cr = crystalView(frame: CGRect(center: CGPoint(x: item.locationX, y: item.locationY), size: CGSize(width: 100, height: 100)), text: item.name,num:item.num)
                                                crystals.append(cr)
                                                
                                            }
                                            for item in room.floors {
                                                let flo = FloorInformation(locationX: item.locationX, locationY: item.locationY, width: item.width, height: item.height, name: item.name,imagedata: item.textureData)
                                                let fl = roomComponent(frame: CGRect(center: CGPoint(x: item.locationX, y: item.locationY), size: CGSize(width: item.width, height: item.height)), name: item.name)
                                                choosedFloors.append(flo)
                                                floors.append(fl)
                                            }
                                        
//                                                                                print(path)
//                                                                                var actionob = ActionObject(clearCount: 0, onRoomFlag: true, crystals:choosedCrystals)
//                                                                                path.append("bb")
//                                            flag = true
//                                            roommodel.popoverFlag[roommodel.data.firstIndex(of:room)!] = true
                                            print("実行")
                                        }
                                        .onChange(of: roommodel.fflag[roommodel.data.firstIndex(of:room)!]){
                                            choosedCrystals.removeAll()
                                            choosedFloors.removeAll()
                                            floors.removeAll()
                                            crystals.removeAll()
                                            for item in room.crystals {
                                                let cry = CrystalInformation(clear: false, name: item.name, location: CGPoint(x: item.locationX, y: item.locationY))
                                                choosedCrystals.append(cry)
                                                let cr = crystalView(frame: CGRect(center: CGPoint(x: item.locationX, y: item.locationY), size: CGSize(width: 100, height: 100)), text: item.name ,num:item.num)
                                                crystals.append(cr)
                                                print("これクリスタル\(cr)")
                                            }
                                            for item in room.floors {
                                                let flo = FloorInformation(locationX: item.locationX, locationY: item.locationY, width: item.width, height: item.height, name: item.name,imagedata: item.textureData)
                                                let fl = roomComponent(frame: CGRect(center: CGPoint(x: item.locationX, y: item.locationY), size: CGSize(width: item.width, height: item.height)), name: item.name)
                                                choosedFloors.append(flo)
                                                floors.append(fl)
                                            }
                                        
//                                                                                print(path)
//                                                                                var actionob = ActionObject(clearCount: 0, onRoomFlag: true, crystals:choosedCrystals)
//                                                                                path.append("bb")
//                                            flag = true
                                            print("実行aaaq")
                                        }
                                    MyButton(contentFlag: $roommodel.popoverFlag[roommodel.data.firstIndex(of:room)!] , editFlog: $roommodel.fflag[roommodel.data.firstIndex(of:room)!], choosedCrystals: $choosedCrystals, choosedFloors: $choosedFloors,crystals: $crystals, floors: $floors, bgm: $bgm, loadingFlag: $loadingFlag)
                                        .frame(width: 200,height: 200)
                                        .background(.clear)
                                }
                                
                                
                            }
                           
                        }
                    }
                    .frame(width:UIScreen.main.bounds.width / 7 * 4)
                    ZStack{
                        ZStack{
                            VStack{
                                HStack{
                                    Button(action: {
                                        changeStage = true
                                    }){
                                        Image(systemName: "delete.left")
                                            .foregroundStyle(.white)
                                            .frame(width:50,height:50)
                                            .background(.red)
                                            .clipShape(Circle())
                                        
//                                            .overlay{
////                                                Circle()
////                                                    .frame(width:50,height:50)
////                                                    .foregroundStyle(.red)
//                                            }
                                    }
                                    .alert("Change your stage?", isPresented: $changeStage, actions: {
//                                        VStack{
//                                            TextField("", text: $text)
//                            //                Text("Enter your new map name.")
//                                               
//                                                
//                                        }
                                        Button("Yes", action: {
                                            let realm = try! Realm()
                                            
                                            let choosedata = ChoosedStage()
                                            choosedata.ID = 0
                                            choosedata.level = -1
                                            
                                            
                                            let target = realm.objects(NowColorset.self)
                                            try! realm.write {
                                                realm.add(choosedata, update: .modified)
                                                realm.delete(target)
                                            }
                                            makeshapeModel.choosedst = DatabaseManager.shared.getchoosedStage().level

                                        })
                                        
                                        
                                        Button("Cancel", role: .cancel, action: {})
                                    }, message: {
                                        Text("Your lataset stage data will be deleted.")
//                                            .foregroundStyle(wrong ? .red : .black)
                            //                .opacity(wrong ? 1 : 0)
                                    })
                                    Text("STAGE\(makeshapeModel.choosedst + 1)")
                                        .font(.system(size: 60, weight: .bold, design: .default))
                                        .foregroundStyle(.white)
                                }

                                shapeView()
                                    .frame(width: 200,height: 200)
                            }
                        }
                        .opacity( makeshapeModel.choosedst < 0 ? 0 : 1)
                    }
                }
                VStack{
                    HStack{
                        
                        Text("Stage Select")
                            .font(.system(size: 60, weight: .bold, design: .default))
                            .foregroundStyle(.white)
                    }
                    stageSelectView(choosedst: $makeshapeModel.choosedst)
                        .backgroundStyle(.clear)
//
                }
                .frame(width: UIScreen.main.bounds.width)
                .background(.black)
                .opacity( makeshapeModel.choosedst < 0 ? 1 : 0)
                
                VStack{
                    Text("STAGE\(makeshapeModel.choosedst + 1) ClEAR")
                        .font(.system(size: 60, weight: .bold, design: .default))
                        .foregroundStyle(.white)
                    shapeView()
                        .frame(width: 200,height: 200)
                        .padding(40)
                    Button(action:{
                            if let image = render(), let data = image.pngData(), let png = UIImage(data: data) {
                                self.makeshapeModel.levelup = false
                                let realm = try! Realm()
                                let shapedata = ShapeData()
                                shapedata.imagedata = data
                                shapedata.level =  makeshapeModel.choosedst
                                let leveldata = LevelData()
                                leveldata.ID = 0
                                leveldata.level =  makeshapeModel.choosedst + 1
                                let choosedata = ChoosedStage()
                                choosedata.ID = 0
                                choosedata.level = -1
                                
                                let nowst = NowStage()
                                nowst.ID = 0
                                nowst.level = max( makeshapeModel.choosedst + 1 , DatabaseManager.shared.getnowStage().level)
                                let target = realm.objects(NowColorset.self)
                                try! realm.write {
                                    realm.add(shapedata)
                                    realm.add(leveldata, update: .modified)
                                    realm.add(choosedata, update: .modified)
                                    realm.add(nowst, update: .modified)
                                    realm.delete(target)
                                    print(shapedata)
                                }
                                makeshapeModel.choosedst = DatabaseManager.shared.getchoosedStage().level
                                print( makeshapeModel.choosedst)
                                // ① realmインスタンスの生成

                                // ② 削除したいデータを検索する
//                                        let target = realm.objects(NowColorset.self)/

                                // ③ 部署を更新する
                                do{
                                  try realm.write{
                                    realm.delete(target)
                                  }
                                }catch {
                                  print("Error \(error)")
                                }
                    //                                UserDefaults.standard.setValue(UserDefaults.standard.integer(forKey: "level") + 1, forKey: "level")
                                self.makeshapeModel.colors.removeAll()
                    //                                print(UserDefaults.standard.integer(forKey: "level"))
                                //                    UIImageWriteToSavedPhotosAlbum(png, nil, nil, nil)
                                }
                                                //                    path.append("a")
                    }){
                        Text("OK")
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
                            .padding(.bottom,50)
                    }
                }
                .frame(width:UIScreen.main.bounds.width,height:UIScreen.main.bounds.height)
                .background(.black)
                .opacity(makeshapeModel.levelup ? 1 : 0)
            }
            
        }
        .fullScreenCover(isPresented: $toCreate,onDismiss:{
            bgm.playLoop()
        }){
            EditingView(crystals: $crystals, roomMaps: $floors, id:$id)
        }
        .alert("Create new map", isPresented: $isPresented, actions: {
            VStack{
                TextField("Newproject", text: $text)
//                Text("Enter your new map name.")
                   
                    
            }
            Button("Start", action: {
                if text.count > 0{
                    toCreate = true
                    bgm.stop()
    //                        EditingViewController.projectname = text
                    if !self.text.isEmpty {
                        self.text = self.text + " "
                        Task { @MainActor in
                            EditingViewController.projectname = text
                        }
                    }
                }else{
                    wrong = true
                }

            })
            
            
            Button("Cancel", role: .cancel, action: {})
        }, message: {
            Text("Please enter your new project name.")
                .foregroundStyle(wrong ? .red : .black)
//                .opacity(wrong ? 1 : 0)
        })
        .onAppear(){
            makeshapeModel.dataset()
            roommodel.dataset()
            
        }
        .onChange(of: loadingFlag){
            makeshapeModel.dataset()
            roommodel.dataset()
        }


    }
    
    private func shapeView() -> some View{
        ZStack{
            levelZero(colors:$makeshapeModel.colors)
                .opacity(makeshapeModel.choosedst == 0 ? 1 : 0)
            levelOne(colors:$makeshapeModel.colors)
                .opacity(makeshapeModel.choosedst == 1 ? 1 : 0)

            levelTwo(colors:$makeshapeModel.colors)
                .opacity(makeshapeModel.choosedst == 2 ? 1 : 0)

            levelThree(colors:$makeshapeModel.colors)
                .opacity(makeshapeModel.choosedst == 3 ? 1 : 0)

            levelFour(colors:$makeshapeModel.colors)
                .opacity(makeshapeModel.choosedst == 4 ? 1 : 0)
        }
        .onAppear(){
            print("このviewだお\(makeshapeModel.choosedst)")
        }
    }

    @MainActor
    func render() -> UIImage? {
        let renderer = ImageRenderer(content: shapeView())

//        renderer.scale = displaySc
        renderer.scale = 15

        return renderer.uiImage
    }
}

@available(iOS 17.0, *)
struct MyButton: View {
//    @Binding var flag:Bool
    @Binding var contentFlag:Bool
    @Binding var editFlog:Bool
    @State var isshow = false
    @Binding var choosedCrystals:[CrystalInformation]
    @Binding var choosedFloors:[FloorInformation]
    @Binding var crystals:[crystalView]
    @Binding var floors:[roomComponent]
    
    @State var myid:String = ""
    
    @Binding var bgm:Sound
    
    @Binding var  loadingFlag:Bool
    var body: some View {
        Button(action: {
            isshow = true
//            contentFlag = true
        }){
            Text("")
                .padding()
                .frame(width: 200, height: 200)
        }

        .popover(isPresented: $isshow, content: {
            popOverView(flag: $contentFlag, editFlog: $editFlog, choosedCrystals: $choosedCrystals, choosedFloors: $choosedFloors,crystals: $crystals, floors: $floors,myid:$myid, bgm: $bgm, loadingFlag: $loadingFlag)
                .padding()
                .presentationCompactAdaptation(.popover)
        })
    }
}

@available(iOS 17.0, *)
struct popOveLevelrView :View {
    
    @Environment(\.dismiss) private var dismiss
    
    let decideButton = Sound("決定ボタンを押す2")
    
    @Binding var isshow:Bool
    
//    @Binding colors
    
//    @Binding var bgm:Sound
    
    var shapesSet = [1,2,4,7,8]
    
    @State var nowst:Int = DatabaseManager.shared.getnowStage().level
     
    @Binding var choosedst:Int
    
    @State var shapedata:[shapesetData] = [shapesetData(level: 0, shapesCount: 1,popov: false),shapesetData(level: 1, shapesCount: 2,popov: false),shapesetData(level: 2, shapesCount: 4,popov: false),shapesetData(level: 3, shapesCount: 7,popov: false),shapesetData(level: 4, shapesCount: 8,popov: false)]
    
    @State var colors:[[Color]] = [[]]
    
    @State var rangeNum :Int = 0
    var body: some View {
        VStack{
            Text("\(shapesSet[rangeNum]) Shape")
                .font(.system(size: 20,weight: .semibold))
                .foregroundStyle(.white)

//            .frame(width: 100,height: 100)
            Button(action:{
                if nowst >= rangeNum {
                    isshow = true
                    let realm = try! Realm()
                    let choosedstage = ChoosedStage()
                    choosedstage.ID = 0
                    choosedstage.level = rangeNum
                    try! realm.write {
                        realm.add(choosedstage, update: .modified)
                    }
                    nowst = DatabaseManager.shared.getnowStage().level
                    choosedst = DatabaseManager.shared.getchoosedStage().level
                }
                dismiss()
                
            }){
                Text("Select")
                    .font(.system(size: 20,weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width:100,height: 50)
                    .background(nowst >= rangeNum ? .cyan : .gray)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
//                    .background(.cyan)
                    .padding(10)
//                    .disabled(nowst >= rangeNum ? false : true)
            }
        }
        .frame(width: 200,height: 200)
        .background(.pink)
        
    }
}

@available(iOS 17.0, *)
struct stageSelectView:View {
    
    @State var isshow = false
    
    @State var nowst:Int = DatabaseManager.shared.getnowStage().level
     
    @Binding var choosedst:Int
    
    @State var shapedata:[shapesetData] = [shapesetData(level: 0, shapesCount: 1,popov: false),shapesetData(level: 1, shapesCount: 2,popov: false),shapesetData(level: 2, shapesCount: 4,popov: false),shapesetData(level: 3, shapesCount: 7,popov: false),shapesetData(level: 4, shapesCount: 8,popov: false)]
    
    @State var colors:[[Color]] = [[]]
    
    var body: some View {
        ScrollView{
            VStack{
                ForEach(0..<5) { rangeNum in
                    Text("STAGE\(rangeNum + 1)")
                        .bold()
                        .padding(.top,20)
                        .foregroundStyle(.white)
                    ZStack{
                        LottieView(name: "Animation - 1708874158662")
                            .frame(width:230,height:230)
                            .opacity(shapedata[rangeNum].popov ? 1:0)
                        Button(action:{
                            shapedata[rangeNum].popov = true
                        }){
                            Circle()
                                .frame(width:100,height: 100)
                                .foregroundColor(nowst >= rangeNum ? .red : .gray)
                                .padding(10)
                                                
                        }
                        .popover(isPresented: $shapedata[rangeNum].popov , content: {
                            popOveLevelrView(isshow: $isshow, choosedst: $choosedst, rangeNum: rangeNum)
                            .presentationCompactAdaptation(.none)
                        })
                    }
                    
                    Circle()
                        .frame(width:10,height: 10)
                        .foregroundColor(nowst >= rangeNum ? .orange : .gray)
                    Circle()
                        .frame(width:10,height: 10)
                        .foregroundColor(nowst >= rangeNum ? .orange : .gray)
                    Circle()
                        .frame(width:10,height: 10)
                        .foregroundColor(nowst >= rangeNum ? .orange : .gray)
                }
                Text("coming soon...")
                    .bold()
                    .padding(.top,20)
                    .foregroundStyle(.white)
            }
            
        }
        .background(.black)
        .onAppear(){
            
        }
       
    }
}

struct RectangleGetter: View {
    @Binding var rect: CGRect
    
    
  
    var body: some View {
        GeometryReader { geometry in
            self.createView(proxy: geometry)
        }
    }
    
    func createView(proxy: GeometryProxy) -> some View {
        DispatchQueue.main.async {
            self.rect = proxy.frame(in: .global)
        }
        return Rectangle().fill(Color.clear)
    }
}

@available(iOS 17.0, *)
struct popOverView :View {
    
    @Environment(\.dismiss) private var dismiss
    
    let decideButton = Sound("決定ボタンを押す2")
    
    @Binding var flag:Bool
    @Binding var editFlog:Bool
    @Binding var choosedCrystals:[CrystalInformation]
    @Binding var choosedFloors:[FloorInformation]
    @Binding var crystals:[crystalView]
    @Binding var floors:[roomComponent]
    @Binding var myid:String
    
    var delegate: DismissHandlerDelegate?
    
    @Binding var bgm:Sound
    
    @Binding var  loadingFlag:Bool
    
    var body: some View {
        VStack{
            Button(action:{
                editFlog = true
                decideButton.play()
                print(crystals)
                bgm.stop()
            }){
                Text("Edit")
                    .frame(width: 100,height: 50)
//                    .cornerRadius(10)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .background(.cyan)
            }
            Button(action:{
                flag = true
                decideButton.play()
                bgm.stop()

            }){
                Text("PrePare")
                    .frame(width: 100,height: 50)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .background(.cyan)
            }
        }
        .fullScreenCover(isPresented: $flag,onDismiss: {
//            roommodel.dataset()
            loadingFlag.toggle()
            delegate?.handleDismiss()
            bgm = Sound("Towards_the_Future")
            bgm.playLoop()
            dismiss()
        }){
            SpriView(crystals: $choosedCrystals, floors: $choosedFloors)
        }
        .fullScreenCover(isPresented: $editFlog,onDismiss: {
//            makeshapemodel.dataset()
            loadingFlag.toggle()
            bgm = Sound("Towards_the_Future")
            bgm.playLoop()
            delegate?.handleDismiss()
            dismiss()
        }){
            EditingView(crystals: $crystals, roomMaps: $floors, id: $myid)
        }
        
    }
}

struct shapeView:View {
    
    @Binding var colors:[[Color]]
    @Binding var flag:Bool
    @Binding var levelup:Bool
    
    @State private var rect: CGRect = .zero
    
    var body: some View {
        
        CustomButton(flag: $flag, rect: $rect )
            .opacity(levelup  ? 1 : 0)
    }
    
}

struct componentView: View{
    
    @StateObject var componetModel : ComponentViewModel
    
    init(room:Room){
        _componetModel = StateObject(wrappedValue: ComponentViewModel(text: room.name, imageData: room.imageData))
    }
    
    var body: some View{
        ZStack{
            Image(uiImage: UIImage(named: "moblieFrame_hand_back")!)
                .resizable()
                .frame(width: 200,height: 200)
                .scaledToFit()
//                .background(Color.black)
            VStack{
                Image(uiImage: UIImage(data: componetModel.imageData)!)
                    .resizable()
                    .frame(width: 150,height:150)
                Text(componetModel.text)
                    .font(.system(size: 20))
                    .foregroundColor(Color.black)
            }
        }
    }
}

struct CustomButton: UIViewRepresentable {
    
    @Binding var flag:Bool
    @Binding var rect:CGRect
    
    func makeUIView(context: Context) -> UIButton {
            let button = UIButton(frame: CGRect(x: 0, y: 0, width: 500, height: 500))
            button.setTitle("Custom Button", for: .normal)
            button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .blue
            button.addTarget(context.coordinator, action: #selector(Coordinator.didTapCustomButton(sender:)), for: .touchUpInside)
            return button
    }
    
    func updateUIView(_ uiView: UIButton, context: Context) {
    }
    

    func makeCoordinator() -> Coordinator {
        return Coordinator(button: self)
    }

    class Coordinator {
        var button: CustomButton
        
        init(button: CustomButton) {
            self.button = button
        }
        
        @objc func didTapCustomButton(sender: UIButton) {
            let uiImage = UIApplication.shared.windows[0].rootViewController?.view!.getImage(rect: button.rect)
            let imagedata = uiImage?.pngData()
            let realm = try! Realm()
            let shapedata = ShapeData()
            shapedata.imagedata = imagedata
            shapedata.level = UserDefaults.standard.integer(forKey: "level")
            try! realm.write {
                realm.add(shapedata)
                print(shapedata)
            }
            UserDefaults.standard.setValue(UserDefaults.standard.integer(forKey: "level") + 1, forKey: "level")
            button.flag = false
            print(UserDefaults.standard.integer(forKey: "level"))
            
        }
    }
}


struct LevelUpView: UIViewRepresentable {
    
    func makeUIView(context: Context) -> UIView {
        let uiview = UIView(frame: CGRect(x: 0, y: 0, width:UIScreen.main.bounds.width, height: UIScreen.main.bounds.height))
        return UIView()
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        print("aa")
        
        let button = UIButton(frame: CGRect(center: uiView.center, size: CGSize(width: 500, height: 500)))

    }
    
}



class ComponentViewModel : NSObject ,ObservableObject{
    
    @Published var text:String = ""
    @Published var imageData:Data
    
    init(text: String,imageData:Data) {
        self.text = text
        self.imageData = imageData
    }
    
}

@MainActor
class roomModel: ObservableObject{
    
    @Published var isShownDialog: Bool = false
    @Published var data: [Room] = []
    @Published var popoverFlag:[Bool] = []
    @Published var fflag:[Bool] = []
       
       init() {
           self.data = DatabaseManager.shared.getInstance()
           self.popoverFlag = Array(repeating: false, count:self.data.count)
           self.fflag = Array(repeating: false, count:self.data.count)
//           self.colordata = DatabaseManager.shared.getColors()
       }
    func dataset(){
        self.data = DatabaseManager.shared.getInstance()
        self.popoverFlag = Array(repeating: false, count:self.data.count)
        self.fflag = Array(repeating: false, count:self.data.count)

//        self.colordata = DatabaseManager.shared.getColors()
    }
    
}

@MainActor
class MakeShapeModel:ObservableObject{
    
    @Published var colordata: [ClearMap]
    @Published var nowcolorSet:[NowColorset]
    @Published var leveldata:LevelData
    @Published var colors:[[Color]] = []
    @Published var levelup:Bool = false
    @Published var choosedst = -1
    
    @Published var shapesSet = [1,2,4,7,8]
    
    init() {
        self.colordata = DatabaseManager.shared.getColors()
        self.leveldata = DatabaseManager.shared.getlevelData()
        self.nowcolorSet = DatabaseManager.shared.getNowColorset()
        self.choosedst = DatabaseManager.shared.getchoosedStage().level
        print(self.colordata)
        self.colors.removeAll()
        for item in self.nowcolorSet{
            var onecolor:[Color] = []
            for color in item.colorset{
                onecolor.append(Color(red: color.red, green: color.green, blue: color.blue))
            }
            self.colors.append(onecolor)
        }
        print(colors)
        levelCheck()
        
    }
 func dataset(){
     self.colordata = DatabaseManager.shared.getColors()
     self.leveldata = DatabaseManager.shared.getlevelData()
     self.nowcolorSet = DatabaseManager.shared.getNowColorset()
     self.choosedst = DatabaseManager.shared.getchoosedStage().level
     self.colors.removeAll()
     for item in self.nowcolorSet{
         var onecolor:[Color] = []
         for color in item.colorset{
             onecolor.append(Color(red: color.red, green: color.green, blue: color.blue))
         }
         self.colors.append(onecolor)
     }
     levelCheck()
 }
 
 func levelCheck(){
//     let level = UserDefaults.standard.integer(forKey: "level")
     if choosedst >= 0{
         print("レベルだお\(self.choosedst)")
         if shapesSet[self.choosedst] <= self.colors.count{
             levelup = true
    //         self.colors.removeAll()
         }
     }
 }
}

@available(iOS 17.0, *)
extension preparingView: DismissHandlerDelegate {  // ContentViewが遷移元ビュー
    func handleDismiss() {// 何かしらの処理を実行する
        makeshapeModel.dataset()
        roommodel.dataset()
        
    }
}


protocol DismissHandlerDelegate {
    func handleDismiss()
}


struct ClearView: UIViewRepresentable {
    
//    let url: String
    @Binding var colors:[CGColor]

    @Binding var f:Bool
    
    @Binding var ani:Bool
    
    @State var fl = false
    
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
                    UIView.animate(withDuration: 0.4, delay: 0, usingSpringWithDamping: 0.3, initialSpringVelocity: 10, options: .curveEaseOut, animations: {
                        miniview.transform = .identity

                    }) { _ in
                        ani = true
                        fl = true
                        print(ani)
                    }
                    
                }
        }
        

    }
}

struct shapesetData{
    var level:Int = 0
    var shapesCount:Int = 0
    var popov:Bool = false
}
