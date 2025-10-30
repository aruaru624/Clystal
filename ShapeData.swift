import Foundation
import RealmSwift

class ShapeData:Object{
    @Persisted var imagedata:Data!
    @Persisted var level:Int = 0
}

class LevelData:Object{
    
    @Persisted var ID: Int 
    @Persisted var level:Int = 0
    
    override static func primaryKey() -> String? {
        return "ID"
    }
}

//levelの中のシェイプと個数が等しくなったら中身を壊す
class NowColorset:Object{
    @Persisted var day = Date()
    @Persisted var colorset = List<ColorSet>()
    @Persisted var level:Int
}
///0より小さかったらステージ選択無し、大きかったら選択あり
class ChoosedStage:Object{
    
    @Persisted var ID:Int
    @Persisted var level:Int = -1
    
    override static func primaryKey() -> String? {
        return "ID"
    }
}

class NowStage:Object{
    
    @Persisted var ID:Int
    @Persisted var level:Int = 0
    
    override static func primaryKey() -> String? {
        return "ID"
    }
}
