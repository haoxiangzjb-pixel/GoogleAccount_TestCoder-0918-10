//
//  ReverseStringExtension_690732f9.swift
//  String Extension for Reverse Method
//

import Foundation

extension String {
    /// Reverses the string and returns a new String
    func reversed() -> String {
        return String(self.reversed())
    }
    
    /// Reverses the string in place
    mutating func reverse() {
        self = String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, World!"
// let reversedString = originalString.reversed()  // "!dlroW ,olleH"
// 
// var mutableString = "Hello, World!"
// mutableString.reverse()  // mutableString is now "!dlroW ,olleH"