//
//  RewardManager.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/23/25.
//

import Foundation

// recordPurchased(coffee: Coffee)

//redeemReward()

//resetRewards()

//calculateRewards()

//save()

//load()

/* 5 coffees = 1 reward
 Any size/type coffee counts
 Rewards are saved immediately
 
 Can't redeem if no rewards
 */

//manages reward logic

//TODO: 3.1 define class called RewardManager
class RewardManager {
    
    //TODO: 3.5 put the constant rewardThreshold in the class RewardManager
    let rewardThreshold: Int = 5
    
    //TODO: 3.2 add a private variable called reward of type RewardModel
    #warning("reward is a private variable beacsue you only want it to change in on controlled place. in this class its the classRewardManager")

    private var reward: RewardModel = RewardModel()
    
    //TODO: 3.3.1 add empty function definitions for recordPurchase(coffee: Coffee)
    // will upadte rewards later
    func recordPurchase(coffee: Coffee) {
        
    }
    //TODO: 3.3.2 add empty function definitions for redeemReward()
    // will redeem rewards later
    func redeemReward() {
        
        
    }
    //TODO: 3.3.3 add empty function definitions for getProgress()
    // will calculate progress later
    func getProgress() {
        
    }
    //TODO: 3.3.4 add empty function definitions for calculateRewards()
    // will calculate total rewards later
    func calculateRewards() {
        
    }
    //TODO: 3.4 add placeholder private functions called save() and load()
    // will save and load your data later
    #warning("private function is restricted to the file or type where its defined. It can' be accessed from outside of this scope")
    private func save() {
        
    }
    private func load() {
        
    }
}

