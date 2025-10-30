import RealmSwift
import Foundation

class DatabaseManager {
    static let shared = DatabaseManager()
    var realm: Realm? = nil
    
    private init() {
        
    }
    
    func getInstance() -> [Room] {
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(Room.self) else {
            return []
        }
        print(objects)
        return Array(objects)
    }
    
    func getColors() -> [ClearMap] {
        let level = self.getlevelData().level
        print(level)
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(ClearMap.self).filter("level == \(level)") else {
            return []
        }
        print(objects)
        return Array(objects)
    }
    
    func getShapes() -> [ShapeData] {
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(ShapeData.self) else {
            return []
        }
        print(objects)
        return Array(objects)
    }
    
    func getNowColorset() -> [NowColorset] {
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(NowColorset.self) else {
            return []
        }
        print(objects)
        return Array(objects)
    }
    
    func getlevelData() -> LevelData{
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(LevelData.self).first else {
            return LevelData()
        }
        print(objects)
        return objects
    }
    
    func getchoosedStage() -> ChoosedStage{
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(ChoosedStage.self).first else {
            return ChoosedStage()
        }
        print(objects)
        return objects
    }
    
    func getnowStage() -> NowStage{
        do {
            self.realm = try? Realm()
        }
        guard let objects = self.realm?.objects(NowStage.self).first else {
            return NowStage()
        }
        print(objects)
        return objects
    }
}

