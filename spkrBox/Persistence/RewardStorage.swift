//
//  RewardStorage.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/23/25.
//

import Foundation

// totalCoffees - save total number of coffees purchased

// availableRewards - save total rewards

// save(reward: RewardModel) - save progress

// load() -> RewardModel - loads progress - RewardModel

//reset() - clears data for testing

//handles saving rewards locally

//TODO: 4.1 Define class called RewardStorage

class RewardStorage {
    //TODO: 4.2 add private string variable called totalCoffeesKey
#warning("every stored property must have a value: either give a default value or set it in an init")
    private var totalCoffeesKey: String = "total_coffee"
    //TODO: 4.3 add private string variable called availableRewardKey
    private var availableRewardKey: String = "available_reward"
    //TODO: 4.4 create empty function definitions for save(reward: RewardModel)
    func save(reward: RewardModel) {
        
    }
    //TODO: 4.5 create empty function definitions for load() -> RewardModel
    func load() -> RewardModel {
        #warning("every path in a function with a return type has to actually return a value will get an error if there is no return (error will be Missing return in instance method expected to return RewardModel")
        //TODO: fixed but adding a default return to RewardModel()
        return RewardModel()
    }
    //TODO: 4.6 create empty function definitions for reset()
    func reset() {
        
    }
    
}
