import Foundation
import SwiftUI
import UIKit

class ActionViewObservable: ObservableObject {
    @Published var crystal:[crystal] = []
    @Published var clears:[Bool] = []
//    var onLoginAction: (()->Void)! //<-- Button action closure
}

struct ActionView : View{
    @ObservedObject var observable: ActionViewObservable
//    @Published var crystals:[crystal] = []
    var body: some View{
        ActingView()
    }
}

class ActingViewController:UIViewController{
    
    var crystals:[crystal] = []
    var clears:[Bool] = []
    var clearCount = 0
    
    var roomView = UIView(frame: CGRect(x:0,y: UIScreen.main.bounds.height / 3 , width: UIScreen.main.bounds.width, height:UIScreen.main.bounds.height / 3 * 2))
    
    var bridgeView = UIView(frame: CGRect(x:0,y: 0, width: UIScreen.main.bounds.width, height:UIScreen.main.bounds.height / 3 ))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        roomView.backgroundColor = UIColor.gray
        roomView.clipsToBounds = true
        self.view.addSubview(roomView)
        self.view.addSubview(bridgeView)
        bridgeView.backgroundColor = UIColor.black
        let bridge = bridge(frame: CGRect(x: 0, y: 0, width:UIScreen.main.bounds.width, height: 400))
        bridgeView.addSubview(bridge)
        
//        let demoview = actingCrystalView(frame: CGRect(x: 400, y: 400, width:200, height: 200))
//        self.roomView.addSubview(demoview)
    }
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {

           if let touch = touches.first {
               let location = touch.location(in: self.roomView)
//               if let view = touch.view as? actingCrystalView {
////                   let animatedView = AnimateView(frame: <#T##CGRect#>)
//                   if view.changeFlag() {
//                       clearCount += 1
//                   }else{
//                       clearCount -= 1
//                   }
//                   print(clearCount)
//               }
           }
       }
}

class bridge:UIView{
    var tasks:Int = 5
    override init(frame: CGRect) {
        super.init(frame: frame)
        let leftBlock = UIView(frame: CGRect(x: 0, y: 200, width: 100, height: 100))
        let rightBlock = UIView(frame: CGRect(x: UIScreen.main.bounds.width - 100, y: 200, width: 100, height: 100))
        leftBlock.backgroundColor = UIColor.blue
        rightBlock.backgroundColor = UIColor.blue
        
        self.addSubview(leftBlock)
        self.addSubview(rightBlock)
        
        for i in 0..<tasks{
            let bridgeblock = bridgeBlock(frame: CGRect(x: 100 + (Int(UIScreen.main.bounds.width) - 200) / tasks * i, y: 200, width:(Int(UIScreen.main.bounds.width) - 200) / tasks, height: 50))
            self.addSubview(bridgeblock)
        }
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

class bridgeBlock:UIView{
//    var tasks_con:Int
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func draw(_ rect: CGRect) {
        let path = UIBezierPath()
        print(self.center.x)
        path.move(to: CGPoint(x: self.bounds.minX, y: self.bounds.minY))
        path.addLine(to:CGPoint(x: self.bounds.minX, y: self.bounds.maxY))
        path.addLine(to:CGPoint(x: self.bounds.maxX, y: self.bounds.maxY))
        path.addLine(to: CGPoint(x: self.bounds.maxX, y: self.bounds.minY))
        path.close()
        UIColor.white.setFill()
        path.fill()
        path.lineWidth = 5
        UIColor.red.setStroke()
        path.stroke()
    }
}

//class actingCrystalView:UIView{
//    
//    var text = ""
//    var flag = false
//    
//    let textField = UITextField(frame: CGRect(x: -25, y: -15, width: 150, height: 30))
//
//    override init(frame: CGRect) {
//        super.init(frame: frame)
//        self.clipsToBounds = false
//        self.backgroundColor = UIColor.clear
//        let color:UIColor = {
//            switch CreateView.nowSelected{
//            case 0:return UIColor.red
//            case 1:return UIColor.blue
//            case 2:return UIColor.yellow
//            case 3:return UIColor.green
//            default:
//                return UIColor.black
//            }
//        }()
//        let bottomBorder = CALayer()
//        bottomBorder.frame = CGRect(x: 0, y: textField.frame.height - 10, width: textField.frame.width, height: 10.0)
////        textField.backgroundColor = UIColor.white
//        textField.layer.addSublayer(bottomBorder)
//        textField.autocorrectionType = .no
//        //勝手に英語の先頭の文字を大文字にするのをoff
//        textField.autocapitalizationType = .none
////        textField.frame.origin = CGPoint(x: 50, y: 100)
////        textField.
////        print(textField.bounds.minY)
//        
//        textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
//
//
////        textField.center = CGPoint(x: self.bounds.minX, y: self.bounds.minY)
//        print(textField.center)
////        let label = UI
//
////        textField.bounds.height = 50
////        textField.frame = CGRect(x: 0, y:0, width: 150, height: 50)
////        textField.frame = CGRect(x: -37.5, y: -30, width: 150, height: 30)
//        print(self.bounds.origin)
//
//
//        textField.textAlignment = NSTextAlignment.center
////        textField.text = "project\(n)"
////        number += 1
//
//        self.addSubview(textField)
//        
//
//    }
//    
//    let path = UIBezierPath()
////
//
//    override func draw(_ rect: CGRect) {
//        print(self.center.x)
//        path.move(to: CGPoint(x: self.bounds.width / 2, y: self.bounds.height / 2 - self.bounds.width / 4))
//        path.addLine(to:CGPoint(x: self.bounds.width / 4 * 3, y: self.bounds.height / 4 * 3 - self.bounds.width / 4))
//        path.addLine(to: CGPoint(x: self.bounds.width / 2, y: self.bounds.height - self.bounds.width / 4))
//        path.addLine(to: CGPoint(x:self.bounds.width / 4, y: self.bounds.height / 4 * 3 - self.bounds.width / 4))
//        path.close()
//        UIColor.white.setStroke()
//        path.lineWidth = 5
//        path.stroke()
//        UIColor.clear.setFill()
//        path.fill()
//        self.flagToFill()
//    }
//    
//    func flagToFill(){
//        if(flag){
//            UIColor.red.setFill()
//            path.fill()
//        }else{
//            UIColor.clear.setFill()
//            path.fill()
//        }
//    }
//    
//    func changeFlag() -> Bool{
//        flag.toggle()
//        flagToFill()
//        print(flag)
//        
//        return flag
//    }
//
//    required init?(coder aDecoder: NSCoder) {
//            super.init(coder: aDecoder)
//            setup()
//        }
//
//        private func setup() {
//            backgroundColor = .lightGray
//        }
//
//    func animate(){
//        UIView.animate(withDuration: 0.5, delay: 0.0, options: [.curveEaseOut], animations: {
////                path.isHidden = false
//                self.bounds.size = CGSize(width: 0, height: 0)
//                self.alpha = 0.0
//            }) { _ in
//                self.removeFromSuperview()
//            }
//    }
//    
//    
//    @objc func textFieldDidChange(sender: UITextField) {
//        text = self.textField.text!
//    }
//
//
//}

class actingAnimateView:UIView{
    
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
        path.move(to: CGPoint(x: self.bounds.width / 2, y: self.bounds.height / 2 - self.bounds.width / 4))
        path.addLine(to:CGPoint(x: self.bounds.width / 4 * 3, y: self.bounds.height / 4 * 3 - self.bounds.width / 4))
        path.addLine(to: CGPoint(x: self.bounds.width / 2, y: self.bounds.height - self.bounds.width / 4))
        path.addLine(to: CGPoint(x:self.bounds.width / 4, y: self.bounds.height / 4 * 3 - self.bounds.width / 4))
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

extension ActingViewController{
    
    func setup_demoCrystal(){
        
    }
}

struct ActingView: UIViewControllerRepresentable {
    // UIViewControllerを作成するメソッド
    func makeUIViewController(context: Context) -> UIViewController {
        // 指定のUIViewControllerを作成する
        let myViewController: UIViewController = ActingViewController()
        return myViewController
    }

    // UIViewControllerを更新するメソッド
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // UIViewControllerを更新したときの処理
    }
}
