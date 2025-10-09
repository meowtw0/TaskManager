import UIKit

var greeting = "Hello, playground"


struct Circle {
    var radius: Double
    
    var area: Double {
        get {
            return Double.pi * radius * radius
            
        }
        set {
            radius = sqrt(area / Double.pi)
        }
    }
}

var circle = Circle(radius: 3)
print(circle.area) // ~28.27

circle.area = 50
print(circle.radius)
