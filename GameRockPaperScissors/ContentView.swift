//
//  ContentView.swift
//  GameRockPaperScissors
//
//  Created by Mohit Sengar on 16/11/25.
//

import SwiftUI

enum PlayersOptions:String{
    case Rock = "Rock"
    case Paper = "Paper"
    case Scissors = "Scissors"
}

struct ContentView: View {
    @State private var gameOptions = [PlayersOptions.Rock.rawValue, PlayersOptions.Paper.rawValue, PlayersOptions.Scissors.rawValue].shuffled()
    @State private var winLoseSelectionOption = ["Win", "Lose"].shuffled()
    @State private var userWinLoseSelected: String = "Win"
    @State private var userGameOptionSelected: String = PlayersOptions.Paper.rawValue
    @State private var computerWinLoseOptionSelected: String = "Win"
    @State private var computerGameOptionSelected: String = PlayersOptions.Paper.rawValue
    @State private var userScore: Int = 0
    @State private var computerScore:Int = 0
    @State private var showAskToOpt:Bool = false
    @State private var turn:Bool = false
    @State private var gamesPlayedCount:Int = 0
    
    var isTied :Bool{
        return computerGameOptionSelected == userGameOptionSelected
    }
    
    var computerOptionSelection:Int {
        return Int.random(in: 0...2)
    }
    
    var computerWinLoseSelection:Int {
        return Int.random(in: 0...1)
    }
    
    var body: some View {
//        if(gamesPlayedCount==10){
//            showAskToOpt = true
//        }
        
        ZStack{
            Color.white.ignoresSafeArea()
            
            Circle()
                .frame(width: 320)
                .foregroundStyle(.orange.opacity(0.6))
                .blur(radius: 4)
                .offset(x: -150, y: -250)
            
            RoundedRectangle(cornerRadius: 20,style: .continuous)
                .frame(width: 300,height:350)
                .foregroundStyle(.blue.opacity(0.8))
                .blur(radius: 3)
                .rotationEffect(Angle(degrees: 215))
                .offset(x: 100, y: 80)
            
            RoundedRectangle(cornerRadius: 20,style: .continuous)
                .frame(width: 200,height:250)
                .foregroundStyle(.green.opacity(0.8))
                .blur(radius: 3)
                .rotationEffect(Angle(degrees: 115))
                .offset(x: -190, y: 350)
            
            RoundedRectangle(cornerRadius: 20,style: .continuous)
                .frame(width: 180,height:230)
                .foregroundStyle(.white)
                .blur(radius: 3)
                .rotationEffect(Angle(degrees: 115))
                .offset(x: -190, y: 350)
            VStack{
                Spacer()
                
                Text("Play")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
                
                Text("Rock Paper Scissors")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
                
                Spacer()
                
                VStack(alignment:.center, spacing: 20) {
                    Text(turn ? "Computer's turn" : "Your Turn")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                    if !turn {
                        // When user is selecting.
                        Text("Select you want to win or lose ?")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        Picker("Select the option", selection: $userWinLoseSelected, content: {
                            ForEach(winLoseSelectionOption, id: \.self){
                                Text($0)
                            }
                        })
                        .pickerStyle(.segmented)
                        
                        Text("Select what you want to draw to play ?")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        
                        Picker("Select the option", selection: $userGameOptionSelected, content: {
                            ForEach(gameOptions, id: \.self){
                                Text($0)
                            }
                        })
                        .pickerStyle(.segmented)
                        
                        Button("Play your selection"){
                            play()
                        }.buttonStyle(.borderedProminent)
                    }else{
                        // When computer is selecting.
                        
                        Text("Select what you want to draw to play ?")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        
                        Picker("Select the option", selection: $userGameOptionSelected, content: {
                            ForEach(gameOptions, id: \.self){
                                Text($0)
                            }
                        })
                        .pickerStyle(.segmented)
                        
                        Button("Play your selection"){
                            play()
                        }.buttonStyle(.borderedProminent)
                    }
                    
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(.ultraThinMaterial)
                    .cornerRadius(20)
                    .padding()
                
                Spacer()
                
                VStack{
                    Text("Your score: \(userScore)")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                    
                    
                    Text("Computer's score: \(computerScore)")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                }.padding()
                    .frame(maxWidth:.infinity)
                    .background(.ultraThinMaterial)
                    .cornerRadius(20)
                    .padding()
                
                Spacer()
            }
        }.alert("Result", isPresented: $showAskToOpt, actions: {
            Button("OK"){
                if(gamesPlayedCount >= 10){
                    gamesPlayedCount = 0 // Restarting the game.
                    userScore = 0
                    computerScore = 0
                }
            }
        }, message: {Text(gamesPlayedCount < 10 ? (isTied ? "This turn is tied between you and computer" : "Your score is \(userScore) & computer's Score is \(computerScore)") : userScore>computerScore ? "You won this game\nRestarting the game..." :  "Computer won this game\nRestarting the game..." )})
            
    }
    
    func play(){
        if(gamesPlayedCount<10){
            gamesPlayedCount += 1
            whoMakesScore()
            showAskToOpt.toggle()
            gameOptions = gameOptions.shuffled()
            winLoseSelectionOption = winLoseSelectionOption.shuffled()
            turn.toggle()
        }else{
            showAskToOpt.toggle()
        }
    }
    
    func isUserWinned() -> Bool{
        
        if(!turn){
            print("userGameOptionSelected - \(userGameOptionSelected)")
            print("userWinOrLoseOptionSelected - \(userWinLoseSelected)")
            print("computerGameOptionSelected - \(computerGameOptionSelected)")
        }else{
            print("computerGameOptionSelected - \(computerGameOptionSelected)")
            print("computerWinOrLoseOptionSelected - \(computerWinLoseOptionSelected)")
            print("userGameOptionSelected - \(userGameOptionSelected)")
        }
        
        switch(userGameOptionSelected,computerGameOptionSelected){
        case (PlayersOptions.Paper.rawValue,PlayersOptions.Rock.rawValue):
            return true
        case (PlayersOptions.Scissors.rawValue,PlayersOptions.Paper.rawValue):
            return true
        case (PlayersOptions.Rock.rawValue,PlayersOptions.Scissors.rawValue):
            return true
        default:
            return false
        }
    }
    
    func isComputerWinned() -> Bool{
        
        if(!turn){
            print("userGameOptionSelected - \(userGameOptionSelected)")
            print("userWinOrLoseOptionSelected - \(userWinLoseSelected)")
            print("computerGameOptionSelected - \(computerGameOptionSelected)")
        }else{
            print("computerGameOptionSelected - \(computerGameOptionSelected)")
            print("computerWinOrLoseOptionSelected - \(computerWinLoseOptionSelected)")
            print("userGameOptionSelected - \(userGameOptionSelected)")
        }
        
        switch(computerGameOptionSelected,userGameOptionSelected){
        case (PlayersOptions.Paper.rawValue,PlayersOptions.Rock.rawValue):
            return true
        case (PlayersOptions.Scissors.rawValue,PlayersOptions.Paper.rawValue):
            return true
        case (PlayersOptions.Rock.rawValue,PlayersOptions.Scissors.rawValue):
            return true
        default:
            return false
        }
    }
    
//    func whoMakesScore(){
//        computerGameOptionSelected = gameOptions[computerOptionSelection]
//        computerWinLoseOptionSelected = winLoseSelectionOption[computerWinLoseSelection]
//        if(userGameOptionSelected != computerGameOptionSelected){
//            if(turn){
//                let isComputerWinnedThisMatch = !isUserWinned()
//                
//                if (computerWinLoseOptionSelected == "Win"){
//                    if(isComputerWinnedThisMatch){
//                        computerScore+=10
//                    }else{
//                        userScore+=10
//                    }
//                }else{
//                    if(!isComputerWinnedThisMatch){
//                        computerScore+=10
//                    }else{
//                        userScore+=10
//                    }
//                }
//            }else{
//                let isUserWinnedThisMatch = isUserWinned()
//                
//                if (userWinLoseSelected == "Win"){
//                    if(isUserWinnedThisMatch){
//                        userScore+=10
//                    }else{
//                        computerScore+=10
//                    }
//                }else{
//                    if(!isUserWinnedThisMatch){
//                        userScore+=10
//                    }else{
//                        computerScore+=10
//                    }
//                }
//            }
//        }
//    }
    
    func whoMakesScore(){
        computerGameOptionSelected = gameOptions[computerOptionSelection]
        computerWinLoseOptionSelected = winLoseSelectionOption[computerWinLoseSelection]
        if(userGameOptionSelected != computerGameOptionSelected){
            if(turn){
                let isComputerWinnedThisMatch = isComputerWinned()
                
                if(isComputerWinnedThisMatch && computerWinLoseOptionSelected == "Win"){
                    print("Computer win's \(gamesPlayedCount)")
                    computerScore+=10
                    
                }else if(!isComputerWinnedThisMatch && computerWinLoseOptionSelected != "Win"){
                    print("Computer win's \(gamesPlayedCount)")
                    computerScore+=10
                }
                else{
                    print("User win's \(gamesPlayedCount)")
                    userScore+=10
                }
            }else{
                let isUserWinnedThisMatch = isUserWinned()
                
                if(isUserWinnedThisMatch && userWinLoseSelected == "Win"){
                    print("User win's \(gamesPlayedCount)")
                    userScore+=10
                }else if(!isUserWinnedThisMatch && userWinLoseSelected != "Win"){
                    print("User win's \(gamesPlayedCount)")
                    userScore+=10
                }
                else{
                    print("Computer win's \(gamesPlayedCount)")
                    computerScore+=10
                }
            }
        }else{
            print("userGameOptionSelected - \(userGameOptionSelected)")
            print("userWinOrLoseOptionSelected - \(userWinLoseSelected)")
            print("computerGameOptionSelected - \(computerGameOptionSelected)")
            print("This is a tie match \(gamesPlayedCount)")
            showAskToOpt.toggle()
        }
    }
}

#Preview {
    ContentView()
}
