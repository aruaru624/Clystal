import Foundation
import SwiftUI
import UIKit
import RealmSwift
import PencilKit


class HomeEditViewController:UIViewController{
    
    var data: [ShapeData] = []
    
    var selected:Int = 0
    
    var isediting = false
    
    let tableView:UITableView = {
        let view = UITableView(frame: CGRect(x: 0, y: 0, width: 500, height: 500), style: .grouped)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let realm = try! Realm()
        let result = realm.objects(ShapeData.self)
        data.append(contentsOf: Array(result))
        
        tableView.delegate = self
        tableView.dataSource = self
        view.addSubview(tableView)
        tableView.reloadData()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        let touch = touches.first
        let view = touch?.view
        print("aa")
        
        if view == self{
            if isediting{
                
            }else{
                
            }
        }

    }
    
}

extension HomeEditViewController:UITableViewDelegate,UITableViewDataSource{
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        data.count
    }
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
//        let uiview = UIView(frame: CGRect(center: cell.contentView.center, size: CGSize(width: (UIScreen.main.bounds.width - UIScreen.main.bounds.height) / 3 * 2 - 20, height: 100)))
//        cell.contentView.addSubview(uiview)
//        uiview.backgroundColor = .red
        let uiimageView = UIImageView(frame: CGRect(center: cell.contentView.center, size: CGSize(width: 150, height: 150)))
        let uiimage = UIImage(data: data[indexPath.row].imagedata)
//        uiimage..scaledToFit()
        uiimageView.image = uiimage
        uiimageView.contentMode = .scaleToFill
        cell.contentView.addSubview(uiimageView)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            return 160
    }
    
    func tableView(_ table: UITableView,didSelectRowAt indexPath: IndexPath) {
        selected = indexPath.row
    }
    
}

struct HomeEditView: UIViewControllerRepresentable {
    // UIViewControllerを作成するメソッド
    func makeUIViewController(context: Context) -> UIViewController {
        // 指定のUIViewControllerを作成する
        let myViewController: UIViewController = HomeEditViewController()
        return myViewController
    }

    // UIViewControllerを更新するメソッド
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // UIViewControllerを更新したときの処理
    }
}
