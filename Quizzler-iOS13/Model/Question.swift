//
//  Question.swift
//  Quizzler-iOS13
//
//  Created by steradian on 04/03/26.
//  Copyright © 2026 The App Brewery. All rights reserved.
//

import Foundation

struct Question {
    let text: String
    let answer : [String]
    let correctAnswer: String
    
    
    init(q: String, a: [String], c: String){
        text = q
        answer = a
        correctAnswer = c
    }
}
