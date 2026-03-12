import Cocoa

//var greeting = "Hello, playground"
//var name = "Leo"
//var nama: String = "Leo"
//
//print(nama)
//print(name)

//let filename = "paris.jpg"
//print(filename.hasSuffix(".jpg"))
//
//let number = 120
//print(number.isMultiple(of: 3))
//
//struct Album {
//    let title: String
//    let artist: String
//    let year: Int
//    
//    func printSummary(){
//        print("\(title) \(year) \(artist)")
//    }
//}
//
//let red = Album(title: "mcr", artist: "muklis", year: 10)
//let wings = Album(title: "wings", artist: "muklis", year: 12)
//
//red.printSummary()
//wings.printSummary()
//
//print(red.title)
//print(red.year)

struct Employee {
    let name: String
    var vacationRemaining: Int
    
    mutating func takeVacation(days: Int){
        if vacationRemaining > days{
            vacationRemaining -= days
            print("I'm going on vacation!")
            print("Days remaining: \(vacationRemaining)")
        } else {
            print("Opps! There aren't enoough days remaining")
        }
        
    }
}

var archeri = Employee(name: "Archeri", vacationRemaining: 10)
archeri.takeVacation(days: 5)
print(archeri.vacationRemaining)

struct User {
    var name: String
    var age: Int
    var city: String
    
    func authenticate(_ user: User){
        
    }
}

var archeri2 = User(name: "Archeri", age: 23, city: "Jakarta")
archeri2.authenticate(archeri2)


// Tupple fundamental
func fetchSummary() -> (name: String, age: Int, city: String){
    return(name:"leo", age:20, city: "batam")
}

let userTuple = fetchSummary()
print(userTuple.name)
print("name:", userTuple.name)

