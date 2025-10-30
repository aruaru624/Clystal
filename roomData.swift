import RealmSwift
import Foundation


class Room: Object{
    @Persisted var name: String = ""
    @Persisted var imageData : Data!
    @Persisted var floors = List<floor>()
    @Persisted var crystals = List<crystal>()
    @Persisted var ID = UUID().uuidString
    
    override static func primaryKey() -> String? {
        return "ID"
    }

    
    
}

class crystal: Object{
    @Persisted var locationX : Double = 0.0
    @Persisted var locationY : Double = 0.0
    @Persisted var name : String = ""
    @Persisted var num : Int = 0
}

class floor: Object{
    @Persisted var locationX : Double = 0.0
    @Persisted var locationY : Double = 0.0
    @Persisted var width:Double = 0.0
    @Persisted var height:Double = 0.0
    @Persisted var name : String = ""
    @Persisted var textureData : Data?
}



