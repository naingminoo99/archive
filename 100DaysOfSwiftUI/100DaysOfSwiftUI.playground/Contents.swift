import Cocoa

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


