//
//  ViewController.swift
//  Quizzler-iOS13
//
//  Created by Angela Yu on 12/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var quizScore: UILabel!
    
    @IBOutlet weak var answerOne: UIButton!
    @IBOutlet weak var answerTwo: UIButton!
    @IBOutlet weak var answerThree: UIButton!
    
    var quizBrain = QuizBrain()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        updateUI()
        
    }



    @IBAction func AnswerButton(_ sender: UIButton) {
        let userAnswer = sender.currentTitle!
    let userGotRight = quizBrain.checkAnswer(userAnswer)
        
        if userGotRight {
            sender.backgroundColor = UIColor.green
        } else {
            sender.backgroundColor = UIColor.red
        }
        
        quizBrain.nextQuestion()
        
        Timer.scheduledTimer(timeInterval: 0.3, target: self, selector: #selector(updateUI), userInfo: nil, repeats: false)
    }
    
    @objc func updateUI (){
        answerOne.setTitle(quizBrain.getAnswerText(1), for: .normal)
        answerTwo.setTitle(quizBrain.getAnswerText(2), for: .normal)
        answerThree.setTitle(quizBrain.getAnswerText(3), for: .normal)
        questionLabel.text = quizBrain.getQuestionText()
        progressBar.progress = quizBrain.getProgress()
        
        answerOne.backgroundColor = .clear
        answerTwo.backgroundColor = .clear
        answerThree.backgroundColor = .clear
        
        quizScore.text = "Score: \(quizBrain.getScore())"
        
    }
    
}

