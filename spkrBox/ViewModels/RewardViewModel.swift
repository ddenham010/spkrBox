//
//  RewardViewModel.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/24/25.
//

import Foundation
import SwiftUI
//TODO: 6.1 import Combine
import Combine

//TODO: 6.2 create a class called RewardViewModel conforming to ObservableObject. @Published and ObservableObject come from the Combine framework, so Swift needs you to import it.
#warning("the warning in task 5 on content view should be fix after adding this.")
class RewardViewModel: ObservableObject {
    var defaults = UserDefaults.standard
    @Published var showRedemptionMessage: Bool = false
    @Published var hasPendingFreeCoffee: Bool = false
    //TODO: 6.3 inside the class add a @Published variable called reward of type Reward model
    //TODO: 6.5 add initializer by giving your variables default values
    @Published var reward:  RewardModel = RewardModel()
    init() {
        reward.totalCoffeesPurchased = defaults.integer(forKey: "totalCoffeesPurchased")
        reward.availableRewards = defaults.integer(forKey: "availableRewards")
       
    }
//TODO: 6.4 add a private variable called manager of type RewardManager
    //TODO: 6.6 add initializer by giving your variables default values
    private var manager: RewardManager = RewardManager()
   
    //TODO: 6.7.1 add function named recordPurchase that takes a coffee parameter of type Coffee.
   
    func recordPurchase(coffee: Coffee) {
        //TODO: 6.7.2 inside the function call recordPurchase function from your RewardManager(the manager variable)
        #warning("when this function runs, ti will tell the RewardManager to ass one coffee to the reward progress")
        manager.recordPurchase(coffee: coffee)
        
    }
    //TODO: 6.7.3 add function named buyCoffee that takes a coffee parameter of type Coffee.
    func buyCoffee(coffee: Coffee) {
        //TODO: 6.7.4 inside the function call recordPurchase
        #warning("when the user buys coffee, your view calls this, which then calls the manager")
        recordPurchase(coffee: coffee)
        
    }
    //TODO: 6.8.2 add function named redeemReward that triggers reward redemption through the manager.
    func redeemReward() {
        //TODO: 6.8.2 tell the reward manager to redeem a reward
        if reward.availableRewards > 0 {
            reward.availableRewards -= 1
            reward.totalCoffeesPurchased = 0
            hasPendingFreeCoffee = true
            
            defaults.set(reward.totalCoffeesPurchased, forKey: "totalCoffeesPurchased")
            defaults.set(reward.availableRewards, forKey: "availableRewards")
            
            showRedemptionMessage = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    self.showRedemptionMessage = false
                }
            }
        }
        
        
    }
    //TODO: 6.9.1 add a computed property named progressText that builds a string like "3/ 5 coffees".
    var progressText: String {
       //TODO: 6.9.2 use reward.totalCoffeesPurchased to get the number of coffees the user has brought.
        //TODO: 6.9.3 Use rewardThreshold to show how many are needed for a free one.
       //("Combine them in a string using string interpolation (the \() syntax")
        //TODO: add a return statement that sends that combined text back whenever you us progress text
        return "\(reward.totalCoffeesPurchased) / \(rewardThreshold) coffees"
        
    }
    var progress: Double {
        let current = Double(reward.totalCoffeesPurchased)
        let needed = Double(reward.coffeesNeededForReward)
        return min(current / needed, 1.0)
    }

    func addCoffeePurchase() {
        reward.totalCoffeesPurchased += 1
        
        if reward.totalCoffeesPurchased >= reward.coffeesNeededForReward {
            reward.availableRewards += 1
            reward.totalCoffeesPurchased = 0
            defaults.set(reward.totalCoffeesPurchased, forKey: "totalCoffeesPurchased")
            defaults.set(reward.availableRewards, forKey: "availableRewards")
        }
    }
    func resetRewards() {
        reward.totalCoffeesPurchased = 0
        reward.availableRewards = 0
        defaults.removeObject(forKey: "totalCoffeesPurchased")
        defaults.removeObject(forKey: "availableRewards")
        objectWillChange.send()
    }
    
}
