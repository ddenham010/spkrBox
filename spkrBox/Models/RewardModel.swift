//
//  RewardModel.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/23/25.
//

import Foundation
//struct RewardModel
//totalCoffeesPurchased: Int
//availableRewards: Int
//lastUpdated: Date

#warning("this stores the reward progress data model")

#warning("create a struct named RewardModel")

//TODO: 2.1 create a struct named RewardModel
struct RewardModel {
    //TODO: 2.2 add variables inside struct RewardModel
    //TODO: 2.2.1 add integer variable called totalCoffeesPurchased set it to 0
    var totalCoffeesPurchased: Int = 0
    //TODO: 2.2.2 add integer variable called availableRewards and set it to 0
    var availableRewards: Int = 0
    
    var coffeesNeededForReward: Int = 5
    //TODO: 2.2.3 add optional variable called lastUpdated of type Date
    var lastUpadted: Date?
}
