import Cocoa

var greeting = "Hello, playground"

let temperature = 32.0
let farinhite = temperature * 9 / 5 + 32
let message = "\(temperature)° Celsius is \(farinhite)° Ferinhite"
print(message)


// Day 6 - FizBuzz
let numbers = [Int](1...100)

for number in numbers {
    if (number.isMultiple(of: 3) && number.isMultiple(of: 5)){
        print("FizzBuzz")
    }
    else if (number.isMultiple(of: 5)) {
        print("Buzz")
    }
    else if (number.isMultiple(of: 3)) {
        print("Fizz")
    }
    else {
        print(number)
    }
}

// Day 7 - String Check

func checkSameText(string1 : String, string2: String) -> Bool {
    string1.sorted() == string2.sorted()
}

checkSameText(string1: "bca", string2: "acb")

// Day 8 - String Check

enum squareRootError : Error {
    case outOfbounds , cannotFind
}

func findSquareRootOf(_ x: Int) throws -> Int {
    if x < 0 || x > 10000 {
        throw squareRootError.outOfbounds
    }
    for i in 1...100{
        if i*i == x {
            return i
        }
    }
    throw squareRootError.cannotFind
}

var result = Int()

do {
    try result = findSquareRootOf(5)
    print(result)
}
catch squareRootError.outOfbounds{
    print("Your provided Number is out of range")
}

catch squareRootError.cannotFind {
    print("Cannot find a square root for your number")
}


// Day 11 - Checkpoint 6

struct Car {
    let model : String
    let numberOfSeats : Int
    var currentGear : Int = 0 {
        didSet {
            print("Gear chnaged from \(oldValue) to \(currentGear)")
        }
    }
    
    mutating func changeGear (gear : Int) -> Void {
        if gear >= 0 && gear <= 10 {
            currentGear = gear
        }
        else {
            print("Invalid gear mode")
        }
    }
}

var toyota = Car(model: "Toyota", numberOfSeats: 4)
toyota.changeGear(gear: 9)
toyota.changeGear(gear: 12)
toyota.changeGear(gear: 3)
