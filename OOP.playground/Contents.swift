import UIKit


//class IconToken {
//    var name: String
//    var size: Double
//    var color: String
//    
//    init(name: String, size: Double, color: String) {
//        self.name = name
//        self.size = size
//        self.color = color
//    }
//}
//
//let people = IconToken(name: "muklis", size: 20, color: "FFFF")
//print(people.name, people.color, people.size)

//struct ColorToken {
//    var hex: String
//    
//    init?(hex: String){
//        guard hex.hasPrefix("#"), hex.count == 7 else {
//            return nil
//        }
//        self.hex = hex
//    }
//}
//
//let brand = ColorToken(hex: "blue")
//print(brand)


//class ShadowToken {
//    var name: String
//    var x: Double
//    var y: Double
//    var blur: Double
//    
//    init(name: String, x: Double, y: Double, blur: Double) {
//        self.name = name
//        self.x = x
//        self.y = y
//        self.blur = blur
//    }
//    
//    convenience init(preset: String){
//        switch preset {
//        case "sm": self.init(name: "shadow-sm", x: 0, y: 2, blur: 4)
//        case "md": self.init(name: "shadow-md", x: 0, y: 4, blur: 12)
//        case "lg": self.init(name: "shadow-lg", x: 0, y: 8, blur: 24)
//        default:
//            self.init(name: "shadow-sm", x: 0, y: 2, blur: 4)
//        }
//        
//    
//    }
//    var cssString: String {
//        return "box-shadow: \(x)px \(y)px \(blur)px"
//    }
//}
//
//// testing design init
//let cardShadow = ShadowToken(name: "card-shadow", x: 0, y: 2, blur: 4)
//let modalShadow = ShadowToken(name: "modal-shadow", x: 2, y: 2, blur: 2)
//print(cardShadow.cssString)
//print(modalShadow.cssString)
//
//// testing convinien init
//
//let sm = ShadowToken(preset: "sm")
//let md = ShadowToken(preset: "md")
//let lg = ShadowToken(preset: "lg")
//
//print(sm.cssString)
//print(md.cssString)
//print(lg.cssString)

// parent class

class View {
    var width: Double
    var height: Double
    var isInvisible: Bool = true
    
    init(width: Double, height: Double) {
        self.width = width
        self.height = height
    }
    
    func render() {
        print("[\(type(of: self))] rendering at \(width) x \(height)")
    }
    
    func hide(){
        isInvisible = false
        print("[\(type(of: self))] hidden")
    }
}


// CHILD 1
class Button: View {
    var label: String
    var isEnable: Bool = true
    
    init(label: String, width: Double, height: Double) {
        self.label = label
        super.init(width: width, height: height)
    }
    
    override func render() {
        super.render()
        print("label: '\(label), enable: \(isEnable)'")
    }
    
    func tap(){
        guard isEnable else {
            print("Button '\(label)' is disable")
            return
        }
        print("Button '\(label)' tapped!")
    }
    
}

// CHILD 2
class TextField: View {
    var placeholder: String
    var currentText: String = ""
    
    init(placeholder: String, width: Double, height: Double) {
        self.placeholder = placeholder
        super.init(width: width, height: height)
    }
    
    override func render(){
        super.render()
        let display = currentText.isEmpty ? placeholder : currentText
        print("text: \(display)")
    }
    
}

// Grand Child inherist from Button

class PrimaryButton: Button {
    var backgroundColor: String
    
    init(label: String, backgroundColor: String) {
        self.backgroundColor = backgroundColor
        super.init(label: label, width: 200, height: 400)
    }
    
    override func render() {
        super.render()
        print("Background: \(backgroundColor)")
    }
}


let saveBtn = Button(label: "Save", width: 120, height: 44)
let emailField = TextField(placeholder: "Enter email", width: 300, height: 44)
let primary = PrimaryButton(label: "Get Started", backgroundColor: "#009902")

saveBtn.render()
emailField.render()
primary.render()

saveBtn.hide()
emailField.hide()
primary.tap()












