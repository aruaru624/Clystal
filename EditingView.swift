import Realm
import SwiftUI
import SpriteKit
import RealmSwift
import Lottie


extension CGRect {
    init(center: CGPoint, size: CGSize) {
        let originX = center.x - size.width / 2.0
        let originY = center.y - size.height / 2.0
        self.init(x: originX, y: originY, width: size.width, height: size.height)
    }
}


class EditingViewController:UIViewController, UIPopoverPresentationControllerDelegate{
    
    private var tableView: UITableView = {
        let view = UITableView(frame: CGRect(center: CGPoint(x:( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 , y:  UIScreen.main.bounds.height / 4), size: CGSize(width:( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2 - 10 , height:UIScreen.main.bounds.height / 2 - 50)), style: .grouped)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.tag = 0
        return view
    }()
    
    private var roomtableView: UITableView = {
        let view = UITableView(frame: CGRect(center: CGPoint(x:( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 , y:  UIScreen.main.bounds.height / 4), size: CGSize(width:( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2 - 10 , height:UIScreen.main.bounds.height / 2 - 50)), style: .grouped)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.tag = 1
        return view
    }()
    
    var crystals:[crystalView] = []
    
    var roomMaps:[roomComponent] = []
    
    var number = 0
    
    ///ボタンコンポーネントを除いたview格納用
    var backView = UIView(frame: CGRect(x:25,y: 25, width:UIScreen.main.bounds.height - 50, height:UIScreen.main.bounds.height - 50 ))
    
    ///部屋用表示View
    var roomBackView = UIView(frame: CGRect(x:25,y: 25, width:UIScreen.main.bounds.height - 50, height:UIScreen.main.bounds.height - 50))
    
    ///クリスタル用表示用view
    var crystalBackView = UIView(frame: CGRect(x:25,y: 25, width:UIScreen.main.bounds.height - 50, height:UIScreen.main.bounds.height - 50 ))
    
    ///ゴミ箱用View
    var trashview = trashView()
    
    
    var changeFlag = true
    
    static var projectname = ""
    
    ///クリスタル編集用View
    var editCrystalView = UIView(frame: CGRect(x:25,y: 25, width:UIScreen.main.bounds.height - 50, height:UIScreen.main.bounds.height - 50))
    
    ///部屋の編集用View
    var editRoomView:roomMapView = roomMapView(frame:  CGRect(x:25,y: 25, width:UIScreen.main.bounds.height - 50 , height:UIScreen.main.bounds.height - 50))
    
    var condition:Int = 0
    
    var conditionFlag = [true,false,false]
    
    var penButton = ToolButton(type: .custom)
    
    var eraserButton = ToolButton(type: .custom)
    
    var pinthButton = ToolButton(type: .custom)
    
    var textureButton = ToolButton(type: .custom)
    
    let image = UIImage(named: "terra-cotta-tile-light")
    
    let texture = UIImageView(frame: CGRect(center:  CGPoint(x: 75, y: 75), size: CGSize(width: 100, height: 100)))
//    var
    var eraserRoomButton = ToolButton(type: .custom)
    
    var pinchRoomButton = ToolButton(type: .custom)
    
    var leftNumber:[Int] = []
    
    var buttonsSet = UIView(frame: CGRect(center:CGPoint(x: (UIScreen.main.bounds.height - 50) / 2 , y: 100) , size: CGSize(width: 450, height: 150)))
    
    var roomButtonsSet = UIView(frame: CGRect(center:CGPoint(x: (UIScreen.main.bounds.height  - 50 ) / 2 , y: 100) , size: CGSize(width: 450, height: 150)))
    
    var id:String = ""
    
    var changeButton = UIButton(type: .custom)
    var listview = UIView(frame: CGRect(center: CGPoint(x:UIScreen.main.bounds.height  + ( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 2 , y: UIScreen.main.bounds.height / 2), size: CGSize(width:( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2, height:UIScreen.main.bounds.height / 2)))
    
    var bgm = Sound("Catch_the_future")
    let backImageView = UIImageView(image: UIImage(named: "moblieFrame_hand_back"))
    
    init(crystals:[crystalView],roomMaps:[roomComponent],id:String){
        // 受け取った引数でプロパティを初期化
        self.crystals = crystals
        self.roomMaps = roomMaps
        self.id = id
        bgm.playLoop()
                // クラスの持つ指定イニシャライザを呼び出す
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.backgroundColor = .black

        backImageView.frame = CGRect(x: 25, y: 25, width: UIScreen.main.bounds.height - 50, height: UIScreen.main.bounds.height - 50)
        let forImageView = UIImageView(image: UIImage(named: "mobileFrame_hand"))
        forImageView.frame = CGRect(x: 0, y: 0, width: UIScreen.main.bounds.height , height: UIScreen.main.bounds.height)
        let forView = UIView(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.height , height: UIScreen.main.bounds.height))
        self.view.addSubview(backImageView)
        self.navigationController?.isNavigationBarHidden = true
        
      
        let listImageView = UIImageView(image: UIImage(named: "list"))
        listImageView.frame = CGRect(x: 0, y: 0, width:( UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2, height:UIScreen.main.bounds.height / 2)
        listview.addSubview(listImageView)
        listview.clipsToBounds = true
        listview.layer.cornerRadius = 20
        changeButton = UIButton(frame: CGRect(center: CGPoint(x: listview.frame.midX, y:  listview.frame.minY), size: CGSize(width: 80, height: 80)))

//        self.editRoomView = roomMapView(frame:  CGRect(x:25,y: 25, width:UIScreen.main.bounds.height - 50 , height:UIScreen.main.bounds.height - 50), mapdata: roomMaps)

        backView.backgroundColor = UIColor.clear
        backView.clipsToBounds = true
        self.view.addSubview(backView)///保留用
        ///
        let pinchGesture = UIPinchGestureRecognizer()
        pinchGesture.addTarget(self, action: #selector(pinchAction(_:) ) )

        self.backView.addGestureRecognizer(pinchGesture)
        
        let firstmap = roomComponent(frame:CGRect(center: CGPoint(x: self.roomBackView.bounds.width / 2, y: self.roomBackView.bounds.height / 2), size: CGSize(width: 400, height: 400)), name: "MyRoom")
        
        firstmap.backgroundColor = UIColor.red
        
//        roomMaps.append(firstmap)
        
        let button = UIButton(frame: CGRect(center: CGPoint(x: listview.frame.midX, y:  listview.frame.minY - 100), size:CGSize(width: 100, height: 40)))
        
        button.setTitle("Save", for: .normal)
        button.setTitleColor(.black, for: .normal)
        
        button.layer.cornerRadius = 10
        
        button.backgroundColor = UIColor.cyan
        
        button.addTarget(self,
                         action: #selector(self.saveRoom(sender:)),
                         for: .touchUpInside)
        
        let buttontohome = UIButton(frame: CGRect(center: CGPoint(x: listview.frame.midX, y:  listview.frame.minY - 150), size:CGSize(width: 100, height: 40)))
        
        buttontohome.setTitle("Home", for: .normal)
        buttontohome.setTitleColor(.black, for: .normal)
        
        
        buttontohome.layer.cornerRadius = 10
        
        buttontohome.backgroundColor = UIColor.cyan
        
        buttontohome.addTarget(self,
                         action: #selector(self.toHome(sender:)),
                         for: .touchUpInside)
        
        self.view.addSubview(button)
        self.view.addSubview(buttontohome)
        
        
        self.backView.addSubview(editRoomView)
        if roomMaps.count == 0{
            self.editRoomView.mapdata.append(firstmap)
            self.editRoomView.addSubview(firstmap)
        }
        
        self.backView.addSubview(editCrystalView)//クリスタル
        hideKeyboardWhenTappedAround()
        
        tableView.delegate = self
        tableView.dataSource = self
        roomtableView.delegate = self
        roomtableView.dataSource = self
        
        
        view.addSubview(listview)
        listview.addSubview(tableView)
        listview.addSubview(roomtableView)
        tableView.reloadData()
        tableView.separatorStyle = .none
        tableView.backgroundView?.backgroundColor = .clear
        tableView.backgroundColor = .clear
        
        roomtableView.reloadData()
        roomtableView.separatorStyle = .none
        roomtableView.backgroundView?.backgroundColor = .clear
        roomtableView.backgroundColor = .clear
        roomtableView.isHidden = true
//        self.editCrystalView.addSubview(forView)
        editCrystalView.addSubview(forImageView)
        
        self.view.addSubview(buttonsSet)
        self.view.addSubview(roomButtonsSet)
        
        self.roomButtonsSet.isHidden = true
//        buttonsSet.backgroundColor = .red
        //        var penButton = UIButton(frame: CGRect(center: CGPoint(x: 75, y: 75), size: CGSize(width: 100, height: 100)),)
        penButton.frame = CGRect(center: CGPoint(x: 75, y: 75), size: CGSize(width: 100, height: 100))
        penButton.setImage(UIImage(systemName: "pencil.line") , for: .normal)
        penButton.backgroundColor = .orange
        penButton.layer.cornerRadius = penButton.bounds.width / 2
        penButton.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        penButton.layer.shadowOpacity = 0.3
        penButton.layer.shadowRadius = 3
        penButton.layer.shadowColor = UIColor.black.cgColor
        //        penButton.imageView?.image = UIImage(systemName: "pencil.line")
        penButton.addTarget(self, action: #selector(self.setPen(sender:)), for: .touchUpInside)
        penButton.titleLabel?.text = "a"
//        penButton.tintColor = .cyan
        //        penButton.
        //        penButton.isEnabled = true
        //        penButton.
        //        penButton.tintColor = .green
        //        var eraserButton = UIButton(frame: CGRect(center:  CGPoint(x: 225, y: 75), size: CGSize(width: 100, height: 100)))
        eraserButton.frame =  CGRect(center:  CGPoint(x: 225, y: 75), size: CGSize(width: 100, height: 100))
        eraserButton.setImage(UIImage(systemName: "eraser") , for: .normal)
        eraserButton.addTarget(self, action: #selector(self.setEraser(sender:)), for: .touchUpInside)
        eraserButton.layer.cornerRadius = eraserButton.bounds.width / 2
        eraserButton.backgroundColor = .cyan
        eraserButton.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        eraserButton.layer.shadowOpacity = 0.3
        eraserButton.layer.shadowRadius = 3
        eraserButton.layer.shadowColor = UIColor.black.cgColor
        //        var pinthButton = UIButton(frame: CGRect(center:  CGPoint(x:375, y: 75), size: CGSize(width: 100, height: 100)))
        pinthButton.frame =  CGRect(center:  CGPoint(x: 375, y: 75), size: CGSize(width: 100, height: 100))
        pinthButton.backgroundColor = .cyan
        pinthButton.imageView?.image = UIImage(systemName: "arrow.down.right.and.arrow.up.left")
        pinthButton.setImage(UIImage(systemName: "arrow.down.right.and.arrow.up.left") , for: .normal)
        pinthButton.addTarget(self, action: #selector(self.setPinch(sender:)), for: .touchUpInside)
        pinthButton.layer.cornerRadius = pinthButton.bounds.width / 2
        pinthButton.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        pinthButton.layer.shadowOpacity = 0.3
        pinthButton.layer.shadowRadius = 3
        pinthButton.layer.shadowColor = UIColor.black.cgColor
        
        
        

        buttonsSet.addSubview(penButton)
        buttonsSet.addSubview(eraserButton)
        buttonsSet.addSubview(pinthButton)
        
        texture.layer.cornerRadius = texture.bounds.width / 2
//        let circle = Circle()
//        eraserButton.setImage(UIImage(systemName: "eraser") , for: .normal)
        textureButton.frame = CGRect(center: CGPoint(x: 75, y: 75), size: CGSize(width: 100, height: 100))
        textureButton.addTarget(self, action: #selector(self.setRoomPen(sender:)), for: .touchUpInside)
        textureButton.layer.cornerRadius = eraserButton.bounds.width / 2
        textureButton.setImage(UIImage(systemName: "pencil.line") , for: .normal)
        textureButton.backgroundColor = .orange

//        textureButton.backgroundColor = .clear
//        texture.image = image
        textureButton.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        textureButton.layer.shadowOpacity = 0.3
        textureButton.layer.shadowRadius = 3
        textureButton.layer.shadowColor = UIColor.black.cgColor
        
//        texture.image
//        texture.image.
        self.roomButtonsSet.addSubview(textureButton)
//        texture.addSubview(textureButton)
        
        eraserRoomButton.frame =  CGRect(center:  CGPoint(x: 225, y: 75), size: CGSize(width: 100, height: 100))
        eraserRoomButton.setImage(UIImage(systemName: "eraser") , for: .normal)
        eraserRoomButton.addTarget(self, action: #selector(self.setRoomEraser(sender:)), for: .touchUpInside)
        eraserRoomButton.layer.cornerRadius = eraserRoomButton.bounds.width / 2
        eraserRoomButton.backgroundColor = .cyan
        eraserRoomButton.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        eraserRoomButton.layer.shadowOpacity = 0.3
        eraserRoomButton.layer.shadowRadius = 3
        eraserRoomButton.layer.shadowColor = UIColor.black.cgColor
        self.roomButtonsSet.addSubview(eraserRoomButton)
        
        pinchRoomButton.frame =  CGRect(center:  CGPoint(x: 375, y: 75), size: CGSize(width: 100, height: 100))
        pinchRoomButton.backgroundColor = .cyan
        pinchRoomButton.imageView?.image = UIImage(systemName: "arrow.down.right.and.arrow.up.left")
        pinchRoomButton.setImage(UIImage(systemName: "arrow.down.right.and.arrow.up.left") , for: .normal)
        pinchRoomButton.addTarget(self, action: #selector(self.setRoomPinch(sender:)), for: .touchUpInside)
        pinchRoomButton.layer.cornerRadius = pinchRoomButton.bounds.width / 2
        pinchRoomButton.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        pinchRoomButton.layer.shadowOpacity = 0.3
        pinchRoomButton.layer.shadowRadius = 3
        pinchRoomButton.layer.shadowColor = UIColor.black.cgColor
        self.roomButtonsSet.addSubview(pinchRoomButton)
        
        self.view.addSubview(forImageView)//手
        
        
        
        changeButton.layer.cornerRadius = changeButton.bounds.midY
        
        changeButton.setImage(UIImage(systemName: "square.fill"), for: .normal)
//        changeButton.imageView?.image = UIImage(systemName: "square")
        changeButton.backgroundColor = UIColor.red
        
        changeButton.addTarget(self, action: #selector(self.changeView(sender:)), for:  .touchUpInside)
        
        
        self.view.addSubview(changeButton)
        
        for item in crystals{
//            createShapeView(cgPoint: CGPoint(x: item.frame.midX, y: item.frame.midY))
            editCrystalView.addSubview(item)
        }
        
        for item in roomMaps{
            editRoomView.mapdata.append(item)
            editRoomView.addSubview(item)
//            if (editRoomView.mapdata.firstIndex(of: item) == 0
        }
        
//        let

        
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    func reloadTableView(){
        self.tableView.reloadData()
        self.roomtableView.reloadData()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        if let touch = touches.first {
            let location = touch.location(in: self.editCrystalView)
            print("a")
            
            if self.condition == 0{
                if touches.first?.view  == editCrystalView {
                    print("タップされた位置：X: \(location.x), Y: \(location.y)")
                    createShapeView(cgPoint: CGPoint(x: location.x, y: location.y))
//                    createAnimate(cgPoint: CGPoint(x: location.x, y: location.y))
//                    animationView.removeFromSuperview()
                }else if touches.first?.view  == editRoomView{
                    
                }else {
                    if let view = touches.first?.view as? crystalView{
                        createAnimate(cgPoint: CGPoint(x: location.x, y: location.y))
                        view.bounds.size = CGSize(width: 80, height: 80)
                    }
                }
            }else if condition == 1{
                if let mview = touches.first?.view as? crystalView{
                    UIView.animate(withDuration: 0.2, delay: 0.0, options: [.curveEaseOut], animations: {
                        //                path.isHidden = false
                        mview.bounds.size = CGSize(width: 0, height: 0)
                        mview.alpha = 0.0
                    }) { _ in
                        if let index = self.crystals.firstIndex(of:mview){
                            self.crystals.remove(at: index)
                            self.leftNumber.append(mview.num)
                            self.leftNumber.sort { $0 < $1 }
                        }
                        mview.removeFromSuperview()
                        self.tableView.reloadData()
//                        EditingViewController.number -= 1
                    }
                }
            }
        }
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if self.condition == 0{
            guard let touch = touches.first, let view = touch.view else { return }
            if touches.first?.view  != backView {
                let location = touch.location(in: self.editCrystalView)

                if let mview = touches.first?.view as? crystalView{
                    mview.center = location
                    view.bounds.size = CGSize(width: 100, height: 100)
                }

            }
        }
    }
    let size = CGSize(width: 100, height: 100)
    func createShapeView(cgPoint:CGPoint){
        var num :Int {
            number += 1
            return number
//            if leftNumber.isEmpty{
//                number+=1
//                return number
//            }else{
//                let top = leftNumber.first
//                leftNumber.remove(at: 0)
//                return top!
//            }
        }
        let shapeView = crystalView(frame: CGRect(x: (cgPoint.x - size.width / 2), y: cgPoint.y - size.height / 2,width: size.width,height: size.height),text: "project\(num)",num: num)
//        let animateView = AnimateView(frame: CGRect(x: (cgPoint.x - size.width / 2), y: cgPoint.y - size.height / 2,width: size.width,height: size.height))
//        EditingViewController.number+=1
        editCrystalView.addSubview(shapeView)
        crystals.append(shapeView)
        self.tableView.reloadData()
//        crystalBackView.addSubview(animateView)
//        animateView.animate()
        
    }
    
    func createAnimate(cgPoint:CGPoint){
        let animateView = AnimateView(frame: CGRect(x: (cgPoint.x - size.width / 2), y: cgPoint.y - size.height / 2,width: size.width,height: size.height))
        editCrystalView.addSubview(animateView)
        animateView.animate()
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        if condition == 0{
            guard let touch = touches.first, let view = touch.view else { return }
            let location = touch.location(in: self.editCrystalView)
            if let mview = touches.first?.view as? crystalView{
                //            createAnimate(cgPoint: CGPoint(x: location.x, y: location.y))
                //            view.bounds.size = CGSize(width: 80, height: 80)
                mview.center = location
            }
        }
        
    }
    var prevPinch:CGFloat = 1
    // Pinch
    @objc func pinchAction(_ gesture: UIPinchGestureRecognizer ){
        if condition == 2 && editCrystalView.isHidden == false{
            ///前回の拡大縮小も含めて初期値からの拡大縮小比率を計算
            let rate = gesture.scale - 1 + prevPinch
            //拡大縮小の反映
            self.backView.transform = CGAffineTransform(scaleX: rate , y: rate )
            
            if(gesture.state == .ended) {
                //終了時に拡大・縮小率を保存しておいて次回に使いまわす
                prevPinch = rate
            }
        }
        
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    func LayerMode(){
        //        let newcry = crystals.map{$0.isHidden = true}
        //        crystals = newcry
        
        
    }
    
    @objc func popMenu(sender:UIButton){
        let popover = UIViewController()

               // コンテンツViewControllerのサイズを指定.
               popover.preferredContentSize = CGSize(width: 200, height: 200)

               // コンテンツViewControllerの背景を青色に設定.
               popover.view.backgroundColor = UIColor.blue
               popover.modalPresentationStyle = .popover

               if let presentationController = popover.popoverPresentationController {
                   presentationController.permittedArrowDirections = .any
                   presentationController.sourceView = sender
                   presentationController.sourceRect = sender.bounds
               }
        let button = UIButton(frame: CGRect(center: CGPoint(x: 100, y: 100), size: CGSize(width: 100, height: 50)))
//        button.addTarget(self, action:#selector(), for: .touchUpInside)
        
        button.titleLabel?.text = "SAVE"
        button.backgroundColor = .red
        popover.view.addSubview(button)

        present(popover, animated: true, completion: nil)
//        let
    }
    @objc func toHome(sender:Any){
        bgm.stop()
        self.dismiss(animated: true)
    }
    
    @objc func saveRoom(sender:Any){
        if self.crystals.count > 0{
            bgm.stop()
            self.editCrystalView.isHidden = false
            
            let realm = try! Realm()
            
            let room = Room()
            room.name = EditingViewController.projectname
            let image = self.backView.convertToImage()
    //        let maskColor:[CGFloat] = [255, 255, 255, 255, 255, 255]
    //        let maskedImage = image..cgImage.copy(maskingColorComponents: maskColor)
    //        room.imageData = image.jpegData(compressionQuality: 1)
            room.imageData = image.pngData()
            var savingCrystal:[crystal] = []
            var savingFloor:[floor] = []
            if id == "none"{
                room.ID = UUID().uuidString
            }else{
                room.ID = id
            }
            //        var savingCrystal:[crystal] = []
            
            for item in crystals{
                let crystal = crystal()
                crystal.locationX = item.frame.midX
                crystal.locationY = item.frame.midY
                crystal.name = item.text
                crystal.num = item.num
                
                savingCrystal.append(crystal)
            }
            
            for item in editRoomView.mapdata{
                let floor = floor()
                floor.locationX = item.frame.midX
                floor.locationY = item.frame.midY
                floor.name = item.name
                floor.width = item.bounds.width
                floor.height = item.bounds.height
                floor.textureData = item.uiimage.jpegData(compressionQuality: 1)
                savingFloor.append(floor)
            }
            room.crystals.append(objectsIn: savingCrystal)
            room.floors.append(objectsIn: savingFloor)
            
            try! realm.write {
                realm.add(room, update: .modified)
                print(room)
            }
            self.dismiss(animated: true)
        }else{
            let alert = UIAlertController(title: "Error: No Crystal", message: "Put more than one crystal", preferredStyle: .alert)
            let ok = UIAlertAction(title: "OK", style: .default, handler: {_ in
                
            })
            alert.addAction(ok)
            self.present(alert, animated: true)
        }

        
    }
    
    func setImage(){
        let vc = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 500))
//        let button = UIButton
//        let button1 = UIButton(frame: CGRect)
    }
    
    @objc func changeView(sender:Any){
        self.changeFlag.toggle()
        if(changeFlag){
            changeButton.setImage(UIImage(systemName: "square.fill"), for: .normal)
            self.editCrystalView.isHidden = false
            self.buttonsSet.isHidden = false
            self.roomButtonsSet.isHidden = true
            self.roomtableView.isHidden = true
            self.tableView.isHidden = false
//
//            self.roomMaps.removeAll()
//
//            print( self.editRoomView!.subviews )
//            for view in self.editRoomView!.subviews{
//                if let mview = view as? roomComponent{
//                    roomMaps.append(mview)
//                }
//            }
        }else{
            changeButton.setImage(UIImage(systemName: "house"), for: .normal)

            editCrystalView.isHidden = true
            self.buttonsSet.isHidden = true
            self.roomButtonsSet.isHidden = false
            self.roomtableView.isHidden = false
            self.tableView.isHidden = true

        }
    }
    
    @objc func setPen(sender:Any){
        condition = 0
        for i in 0..<conditionFlag.count{
            if(i == condition){
                conditionFlag[i] = true
            }else{
                conditionFlag[i] = false
            }
        }
        if conditionFlag[0]{
            penButton.setImage(UIImage(systemName: "pencil.line") , for: .normal)
            pinthButton.setImage(UIImage(systemName: "arrow.down.right.and.arrow.up.left"),for: .normal)
            eraserButton.setImage(UIImage(systemName: "eraser") , for: .normal)
            penButton.backgroundColor = .orange
            pinthButton.backgroundColor = .cyan
            eraserButton.backgroundColor = .cyan




        }
        print(conditionFlag)
    }
    
    @objc func setEraser(sender:Any){
        condition = 1
        for i in 0..<conditionFlag.count{
            if(i == condition){
                conditionFlag[i] = true
            }else{
                conditionFlag[i] = false
            }
        }
        if conditionFlag[1]{
            eraserButton.setImage(UIImage(systemName: "eraser.fill") , for: .normal)
            penButton.setImage(UIImage(systemName: "pencil") , for: .normal)
            pinthButton.setImage(UIImage(systemName: "arrow.down.right.and.arrow.up.left"),for: .normal)
            penButton.backgroundColor = .cyan
            pinthButton.backgroundColor = .cyan
            eraserButton.backgroundColor = .orange

        }
        print(conditionFlag)
        
    }
    
    @objc func setPinch(sender:Any){
        condition = 2
        for i in 0..<conditionFlag.count{
            if(i == condition){
                conditionFlag[i] = true
            }else{
                conditionFlag[i] = false
            }
        }
        if conditionFlag[2]{
//            pinthButton.imageView?.image = UIImage(systemName: "arrow.down.right.and.arrow.up.left.backward")
            pinthButton.setImage(UIImage(systemName: "arrow.down.forward.and.arrow.up.backward"), for: .normal)
            eraserButton.setImage(UIImage(systemName: "eraser") , for: .normal)
            penButton.setImage(UIImage(systemName: "pencil") , for: .normal)
            penButton.backgroundColor = .cyan
            pinthButton.backgroundColor = .orange
            eraserButton.backgroundColor = .cyan


        }
        print(conditionFlag)
        
    }
    
    @objc func setRoomPen(sender:Any){
        editRoomView.condition = 0
        textureButton.setImage(UIImage(systemName: "pencil.line") , for: .normal)
        pinchRoomButton.setImage(UIImage(systemName: "arrow.down.right.and.arrow.up.left"),for: .normal)
        eraserRoomButton.setImage(UIImage(systemName: "eraser") , for: .normal)
        textureButton.backgroundColor = .orange
        pinchRoomButton.backgroundColor = .cyan
        eraserRoomButton.backgroundColor = .cyan
    }
    
    @objc func setRoomEraser(sender:Any){
        editRoomView.condition = 1
        eraserRoomButton.setImage(UIImage(systemName: "eraser.fill") , for: .normal)
        textureButton.setImage(UIImage(systemName: "pencil") , for: .normal)
        pinchRoomButton.setImage(UIImage(systemName: "arrow.down.right.and.arrow.up.left"),for: .normal)
        textureButton.backgroundColor = .cyan
        pinchRoomButton.backgroundColor = .cyan
        eraserRoomButton.backgroundColor = .orange
        
    }
    
    @objc func setRoomPinch(sender:Any){
        editRoomView.condition = 2

        pinchRoomButton.setImage(UIImage(systemName: "arrow.down.forward.and.arrow.up.backward"), for: .normal)
        eraserRoomButton.setImage(UIImage(systemName: "eraser") , for: .normal)
        textureButton.setImage(UIImage(systemName: "pencil") , for: .normal)
        textureButton.backgroundColor = .cyan
        pinchRoomButton.backgroundColor = .orange
        eraserRoomButton.backgroundColor = .cyan
    }

    
    @objc func popTexturechoose(sender:UIButton){
//        let vc = UIViewController()
//        let uibutton = UIButton(frame: <#T##CGRect#>)
//        vc.modalPresentationStyle = .popover
//        vc.popoverPresentationController?.sourceView = sender.superview
//        vc.popoverPresentationController?.sourceRect = sender.frame
//        vc.popoverPresentationController?.permittedArrowDirections = .up // 矢印の向きを制限する場合
//        vc.popoverPresentationController?.delegate = self // Phone で Popover を表示するために必要
//        present(vc, animated: true)
    }
}
class roomMapView:UIView{
    
    var condition:Int = 0
    
    var thinkingFlag = false
    
    var thinkingView = UIView()
    
    var mapdata:[roomComponent] = []
    
    
    var prevPinch:CGFloat = 1
    
    var prevAllPinch:CGFloat = 1
    
    override init(frame:CGRect){
        super.init(frame: frame)
        self.clipsToBounds = true
        self.backgroundColor = .clear
        
        for item in mapdata {
            let view = item
            self.addSubview(view)
        }
        
        
        

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        let touch = touches.first
        let view = touch?.view
//        print("aa")
        print(view?.layer.name)
        
        if view == self && !thinkingFlag{
            if condition == 0{
                print("adfg")
                thinkingFlag = true
                thinkingView.isHidden = false
                thinkingView = UIView(frame: CGRect(center:self.center, size: CGSize(width: UIScreen.main.bounds.height - 50, height: UIScreen.main.bounds.height - 50)))
                let miniview = UIView(frame: CGRect(center:CGPoint(x: thinkingView.bounds.width / 2, y: thinkingView.bounds.height / 2), size: CGSize(width: 200, height: 200)))
                let addButton = UIButton(frame: CGRect(center: CGPoint(x: thinkingView.bounds.width / 2, y: thinkingView.bounds.height / 2), size: CGSize(width: 100, height: 50)))
                
                addButton.backgroundColor = .cyan
                addButton.titleLabel?.font = .systemFont(ofSize: 30, weight: .semibold)
                addButton.titleLabel?.textColor = .black
                addButton.setTitle("Add", for: .normal)
                addButton.layer.cornerRadius = 10
                addButton.addTarget(self, action: #selector(ComfirmPlace(sender:)), for: .touchUpInside)
                miniview.backgroundColor = .white
                miniview.layer.opacity = 0.3
                let pinchGesture = UIPinchGestureRecognizer()
                pinchGesture.addTarget(self, action: #selector(pinchActionn(_:) ) )
                
                thinkingView.addGestureRecognizer(pinchGesture)
                self.addGestureRecognizer(pinchGesture)
                
                self.addSubview(thinkingView)
                thinkingView.addSubview(miniview)
                thinkingView.addSubview(addButton)
                thinkingView.center = (touch?.location(in: self))!
            }
            
        }else {
            if condition == 1{
                if let mview = view as? roomComponent{
                    if let index = self.mapdata.firstIndex(of:mview){
                        self.mapdata.remove(at: index)
                        mview.removeFromSuperview()
                        if let vc = self.parentViewController as? EditingViewController{
            //                vc.names.append(text)
                            vc.reloadTableView()
                        }
                    }
                }
            }
            
        }
    }
    
    @objc func editRoomComponet(sender:UIButton){
        let vc = UIViewController()
        vc.modalPresentationStyle = .popover
        vc.popoverPresentationController?.sourceView = sender.superview
        vc.popoverPresentationController?.sourceRect = sender.frame
        vc.popoverPresentationController?.permittedArrowDirections = .left
        
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        let touch = touches.first
        let view = touch?.view
        
        if condition == 0{
            if view == self.thinkingView || view == self.thinkingView.subviews.first{
                thinkingView.center = (touch?.location(in: self))!
            }else{
                if let mview = view as? roomComponent{
                    mview.center = (touch?.location(in: self))!
                }
            }
            
            
        }
        
        
    }
    
    @objc func ComfirmPlace(sender:Any){
        var text:String = ""
        var textFieldOnAlert = UITextField()

                let alert = UIAlertController(title: "Type room name",
                                              message: nil,
                                              preferredStyle: .alert)
                alert.addTextField { textField in
                    textFieldOnAlert = textField
                    textFieldOnAlert.returnKeyType = .done
                }

        let doneAction = UIAlertAction(title: "Enter", style: .default) { [self] _ in
                    text = textFieldOnAlert.text!
                    let view = roomComponent(frame: CGRect(center: thinkingView.center, size: CGSize(width: 200 * prevPinch, height: 200 * prevPinch)), name: text)
                    self.addSubview(view)
                    thinkingFlag = false
            for vw in thinkingView.subviews{
                vw.removeFromSuperview()
            }
                    thinkingView.isHidden = true
                    self.mapdata.append(view)
                prevPinch = 1
            if let vc = self.parentViewController as? EditingViewController{
//                vc.names.append(text)
                vc.reloadTableView()
            }
                }

                let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)

                alert.addAction(doneAction)
                alert.addAction(cancelAction)
        
        self.parentViewController!.present(alert, animated: true)

        
    }
    
    @objc func pinchActionn(_ gesture: UIPinchGestureRecognizer ){
        if condition ==  0{
            let rate = gesture.scale - 1 + prevPinch
            //拡大縮小の反映
            self.thinkingView.transform = CGAffineTransform(scaleX: rate , y: rate )
            
            if(gesture.state == .ended) {
                //終了時に拡大・縮小率を保存しておいて次回に使いまわす
                prevPinch = rate
            }
        }else if condition == 2{
            let rate = gesture.scale - 1 + prevAllPinch
            //拡大縮小の反映
            self.transform = CGAffineTransform(scaleX: rate , y: rate )
            
            if(gesture.state == .ended) {
                //終了時に拡大・縮小率を保存しておいて次回に使いまわす
                prevAllPinch = rate
            }
        }
            ////前回の拡大縮小も含めて初期値からの拡大縮小比率を計算
            
        }
    
    override func reloadInputViews() {
        for item in mapdata {
            let view = item
            self.addSubview(view)
        }
    }
}

class roomComponent:UIView{
    
    var name:String = ""
    
    var uiimage = UIImage()
    
    init(frame:CGRect,name:String){
        super.init(frame: frame)
        self.name = name
        
        self.backgroundColor = .red
        
        uiimage = UIImage(named: "terra-cotta-tile-light")!
        
        let uiimageView = UIImageView(frame: CGRect(x: 0, y: 0, width: self.bounds.width, height: self.bounds.height))
        uiimageView.image = uiimage
        
        self.addSubview(uiimageView)
        
        let label = UILabel(frame: CGRect(center: CGPoint(x: self.bounds.width / 2, y: self.bounds.height / 2), size: CGSize(width: 100, height: 50)))
        label.text = name
        label.textAlignment = .center
        self.addSubview(label)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

struct EditingView: UIViewControllerRepresentable {
    
    @Binding var crystals:[crystalView]
    @Binding var roomMaps:[roomComponent]
    @Binding var id:String
    // UIViewControllerを作成するメソッド
    func makeUIViewController(context: Context) -> UIViewController {
        // 指定のUIViewControllerを作成する
        let myViewController: UIViewController = EditingViewController(crystals: crystals, roomMaps: roomMaps, id: id)
        return myViewController
    }

    // UIViewControllerを更新するメソッド
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // UIViewControllerを更新したときの処理
    }
}

private extension UIBezierPath {
    
    func move(to x: CGFloat, _ y: CGFloat) {
        move(to: CGPoint(x: x, y: y))
    }
    
    func addLine(to x: CGFloat, _ y: CGFloat) {
        addLine(to: CGPoint(x: x, y: y))
    }
}


public extension UIView {
    ///UIImageに変換する
    func convertToImage() -> UIImage {
       let imageRenderer = UIGraphicsImageRenderer.init(size: bounds.size)
        return imageRenderer.image { context in
            layer.render(in: context.cgContext)
        }
    }
    ///UIImageを大きさを指定して変換する
    func getImage(rect: CGRect) -> UIImage {
            let renderer = UIGraphicsImageRenderer(bounds: rect)
            return renderer.image { rendererContext in
                layer.render(in: rendererContext.cgContext)
            }
        }
}


extension EditingViewController: UITableViewDelegate, UITableViewDataSource {

    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if(tableView.tag == 0){
            return crystals.count
        } else {
            return (editRoomView.mapdata.count)
        }
        
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        if tableView.tag == 0{
            let uiview = UIView(frame: CGRect(center: cell.contentView.center, size: CGSize(width: (UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2 - 50, height: 60)))
            cell.contentView.addSubview(uiview)
            print(cell.contentView.backgroundColor)
            cell.backgroundColor = .clear
            cell.contentView.backgroundColor = .clear
            uiview.backgroundColor = .white
            
            let label = UILabel(frame: CGRect(center: CGPoint(x: uiview.bounds.midX, y:  uiview.bounds.midY), size: CGSize(width: 100, height: 50)))
            uiview.addSubview(label)
            uiview.layer.cornerRadius = 10
    //        uiview.layer.shadowOffset = CGSize(width: 2, height: 2)
            uiview.layer.shadowColor = UIColor.lightGray.cgColor
            uiview.layer.shadowOpacity = 0.3
            uiview.layer.shadowRadius = 3
            uiview.layer.shadowOffset = CGSize(width: 0, height: 0)
            label.textColor = .black
            label.text = crystals[indexPath.row].text
            label.textAlignment = NSTextAlignment.center
            
            label.font = .boldSystemFont(ofSize: 20)
        }else{
            let uiview = UIView(frame: CGRect(center: cell.contentView.center, size: CGSize(width: (UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2 - 50, height: 60)))
            cell.contentView.addSubview(uiview)
            print(cell.contentView.backgroundColor)
            cell.backgroundColor = .clear
            cell.contentView.backgroundColor = .clear
            uiview.backgroundColor = .white
            
            let label = UILabel(frame: CGRect(center: CGPoint(x: uiview.bounds.midX, y:  uiview.bounds.midY), size: CGSize(width: 100, height: 50)))
            uiview.addSubview(label)
            uiview.layer.cornerRadius = 10
    //        uiview.layer.shadowOffset = CGSize(width: 2, height: 2)
            uiview.layer.shadowColor = UIColor.lightGray.cgColor
            uiview.layer.shadowOpacity = 0.3
            uiview.layer.shadowRadius = 3
            uiview.layer.shadowOffset = CGSize(width: 0, height: 0)
            label.textColor = .black
            label.text = editRoomView.mapdata[indexPath.row].name
            label.textAlignment = NSTextAlignment.center
            
            label.font = .boldSystemFont(ofSize: 20)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 80
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        // 背景色を変更する
        view.tintColor = .clear
        
//        let header = view as! UITableViewHeaderFooterView
        // テキスト色を変更する
//        header.textLabel?.textColor = .white
    }
       
}

class trashView:UIView{
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        let imgView = UIImageView(frame: CGRect(x: self.bounds.midX - 25, y: self.bounds.midY - 25, width: 50, height: 50))
        
        imgView.image = UIImage(systemName: "trash")
        imgView.tintColor = UIColor.blue
        self.addSubview(imgView)
        self.backgroundColor = UIColor.clear
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func draw(_ rect: CGRect) {
        let circle = UIBezierPath(arcCenter: CGPoint(x: self.bounds.midX, y: self.bounds.midY), radius: 40, startAngle: 0, endAngle: CGFloat(Double.pi)*2, clockwise: true)
        UIColor(red: 0, green: 0, blue: 1, alpha: 1.0).setStroke()
        // 線の太さ
        circle.lineWidth = 5
        // 線を塗りつぶす
        circle.stroke()
    }
    
    func animate(){
        UIView.animate(withDuration: 0.2, delay: 0.0, options: [.curveEaseOut], animations: {
//                path.isHidden = false
                self.bounds.size = CGSize(width: 150, height: 150)
//                self.alpha = 0.0
            }) { _ in
//                self.removeFromSuperview()
            }
    }
}

class addRoomView:UIView{
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        let imgView = UIImageView(frame: CGRect(x: self.bounds.midX - 25, y: self.bounds.midY - 25, width: 50, height: 50))
        
        imgView.image = UIImage(systemName: "layer")
        imgView.tintColor = UIColor.blue
        self.addSubview(imgView)
        self.backgroundColor = UIColor.clear
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func draw(_ rect: CGRect) {
        let circle = UIBezierPath(arcCenter: CGPoint(x: self.bounds.midX, y: self.bounds.midY), radius: 40, startAngle: 0, endAngle: CGFloat(Double.pi)*2, clockwise: true)
        UIColor(red: 0, green: 0, blue: 1, alpha: 1.0).setStroke()
        // 線の太さ
        circle.lineWidth = 5
        // 線を塗りつぶす
        circle.stroke()
    }
    
    func animate(){
        UIView.animate(withDuration: 0.2, delay: 0.0, options: [.curveEaseOut], animations: {
//                path.isHidden = false
                self.bounds.size = CGSize(width: 150, height: 150)
//                self.alpha = 0.0
            }) { _ in
//                self.removeFromSuperview()
            }
    }
}
//
class crystalView:UIView{
    
    var text = ""
    
    var num = 0
    
    
    let textField = UITextField(frame: CGRect(x: -25, y: -15, width: 150, height: 30))

    init(frame: CGRect,text:String,num:Int) {
//        self.init(frame: frame, number: number)
        super.init(frame: frame)
        self.num = num
        self.text = text
//        self.frame = frame
        self.clipsToBounds = false
        self.backgroundColor = UIColor.clear
        let color:UIColor = {
            switch CreateView.nowSelected{
            case 0:return UIColor.red
            case 1:return UIColor.blue
            case 2:return UIColor.yellow
            case 3:return UIColor.green
            default:
                return UIColor.black
            }
        }()
        let bottomBorder = CALayer()
        bottomBorder.frame = CGRect(x: 0, y: textField.frame.height - 10, width: textField.frame.width, height: 10.0)
//        textField.backgroundColor = UIColor.white
        textField.layer.addSublayer(bottomBorder)
        textField.autocorrectionType = .no
        //勝手に英語の先頭の文字を大文字にするのをoff
        textField.autocapitalizationType = .none
//        textField.frame.origin = CGPoint(x: 50, y: 100)
//        textField.
//        print(textField.bounds.minY)
        
        textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)


//        textField.center = CGPoint(x: self.bounds.minX, y: self.bounds.minY)
        print(textField.center)
//        let label = UI

//        textField.bounds.height = 50
//        textField.frame = CGRect(x: 0, y:0, width: 150, height: 50)
//        textField.frame = CGRect(x: -37.5, y: -30, width: 150, height: 30)
        print(self.bounds.origin)


        textField.textAlignment = NSTextAlignment.center
//        num = EditingViewController.number
        textField.text = text
        self.text = textField.text!
//        number += 1

        
        var  animationView = LottieAnimationView()
          
        animationView.animation = LottieAnimation.named("Animation - 1708875911492")
        animationView.frame = CGRect(center: CGPoint(x: 50, y: 50), size: CGSize(width: 50, height: 50))
        // 比率
        animationView.contentMode = .scaleAspectFit
        // ループモード
        animationView.loopMode = .playOnce
        animationView.animationSpeed = 1.5
//        animationView.play()
        animationView.translatesAutoresizingMaskIntoConstraints = false
        self.addSubview(animationView)
        animationView.play(completion: {completed in 
            animationView.removeFromSuperview()
        })
        
//        self.sendSubviewToBack(animationView)
        NSLayoutConstraint.activate([
            animationView.heightAnchor.constraint(equalTo: self.heightAnchor),
            animationView.widthAnchor.constraint(equalTo: self.widthAnchor)
        ])
        
        self.addSubview(textField)

    }
//

    override func draw(_ rect: CGRect) {
        let path = UIBezierPath()
        print(self.center.x)
        path.move(to:self.bounds.width / 2,self.bounds.height / 2 - self.bounds.width / 4)
        path.addLine(to: self.bounds.width / 4 * 3, self.bounds.height / 4 * 3 - self.bounds.width / 4)
        path.addLine(to: self.bounds.width / 2, self.bounds.height - self.bounds.width / 4)
        path.addLine(to: self.bounds.width / 4, self.bounds.height / 4 * 3 - self.bounds.width / 4)
        path.close()
        UIColor.red.setStroke()
        path.stroke()
        UIColor.cyan.setFill()
        path.fill()
    }

    required init?(coder aDecoder: NSCoder) {
            super.init(coder: aDecoder)
            setup()
        }

        private func setup() {
            backgroundColor = .lightGray
        }

    func animate(){
        UIView.animate(withDuration: 0.5, delay: 0.0, options: [.curveEaseOut], animations: {
//                path.isHidden = false
                self.bounds.size = CGSize(width: 0, height: 0)
                self.alpha = 0.0
            }) { _ in
                self.removeFromSuperview()
            }
    }
    
    
    @objc func textFieldDidChange(sender: UITextField) {
        text = self.textField.text!
        if let parent = self.parentViewController as? EditingViewController{
//            print("親のViewが存在します。")
            parent.reloadTableView()
        }
//        self.superview.tableview
    }


}

class AnimateView:UIView{
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.backgroundColor = UIColor.clear
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func draw(_ rect: CGRect) {
        let path = UIBezierPath()
        print(self.center.x)
        path.move(to:self.bounds.width / 2,self.bounds.height / 2 - self.bounds.width / 4)
        path.addLine(to: self.bounds.width / 4 * 3, self.bounds.height / 4 * 3 - self.bounds.width / 4)
        path.addLine(to: self.bounds.width / 2, self.bounds.height - self.bounds.width / 4)
        path.addLine(to: self.bounds.width / 4, self.bounds.height / 4 * 3 - self.bounds.width / 4)
        path.close()
        UIColor.white.setStroke()
        path.lineWidth = 6.0
        path.stroke()
    }
    
    func animate(){
        UIView.animate(withDuration: 0.5, delay: 0.0, options: [.curveEaseOut], animations: {
//                path.isHidden = false
                self.bounds.size = CGSize(width: 250, height: 250)
                self.alpha = 0.0
            }) { _ in
                self.removeFromSuperview()
            }
    }
}

extension UIViewController {
    func hideKeyboardWhenTappedAround() {
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(UIViewController.hideKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc func hideKeyboard() {
        view.endEditing(true)
    }
}

extension UIView {
    var parentViewController: UIViewController? {
        get {
            var parentResponder: UIResponder? = self
            while true {
                guard let nextResponder = parentResponder?.next else { return nil }
                if let viewController = nextResponder as? UIViewController {
                    return viewController
                }
                parentResponder = nextResponder
            }
        }
    }
}

class ToolButton : UIButton{

    override init(frame: CGRect) {
        super.init(frame: frame)
//        self.frame =  CGRect(center:  CGPoint(x: 225, y: 75), size: CGSize(width: 100, height: 100))
//        self.setImage(UIImage(systemName: "eraser") , for: .normal)
//        self.addTarget(self, action: #selector(self.setRoomEraser(sender:)), for: .touchUpInside)
//        self.buttonType = .custom
//        self.imageView.image.a
        self.layer.cornerRadius = self.bounds.width / 2
        self.backgroundColor = .cyan
        self.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        self.layer.shadowOpacity = 0.3
        self.layer.shadowRadius = 3
        self.layer.shadowColor = UIColor.black.cgColor
//        self.imageView?.contentMode = .scaleAspectFit
//        self.contentHorizontalAlignment = .fill
//        self.contentVerticalAlignment = .fill
        self.imageView?.frame.size = CGSize(width: self.bounds.width / 2, height: self.bounds.height / 2)
//        self.in
    }
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
}

class textureButton:UIButton{
    var img:UIImage
    init(frame: CGRect,img:UIImage) {
//        self.img = img
        self.img = img
        super.init(frame: frame)
        

//        self.frame =  CGRect(center:  CGPoint(x: 225, y: 75), size: CGSize(width: 100, height: 100))
//        self.setImage(UIImage(systemName: "eraser") , for: .normal)
//        self.addTarget(self, action: #selector(self.setRoomEraser(sender:)), for: .touchUpInside)
//        self.buttonType = .custom
//        self.imageView.image.a
        self.layer.cornerRadius = self.bounds.width / 2
        self.backgroundColor = .cyan
        self.layer.shadowOffset = CGSize(width: 1.0, height: 1.0 )
        self.layer.shadowOpacity = 0.3
        self.layer.shadowRadius = 3
        self.layer.shadowColor = UIColor.black.cgColor
//        self.imageView?.contentMode = .scaleAspectFit
//        self.contentHorizontalAlignment = .fill
//        self.contentVerticalAlignment = .fill
        self.imageView?.frame.size = CGSize(width: self.bounds.width / 2, height: self.bounds.height / 2)
        self.imageView?.image = img
        self.imageView?.layer.cornerRadius = (self.imageView?.bounds.midX)!
//        self.in
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
