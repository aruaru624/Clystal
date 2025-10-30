import RealmSwift
import Foundation

class ClearMap:Object{
    @Persisted var day = Date()
    @Persisted var colorset = List<ColorSet>()
    @Persisted var level:Int
}

class ColorSet: Object{
    @Persisted var red: Double = 0.0
    @Persisted var green : Double = 0.0
    @Persisted var blue : Double = 0.0
}
