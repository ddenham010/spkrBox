//
//  Coffee.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/13/25.
//

import Foundation

struct Coffee: Hashable {
    var name: String
    var assetName: String
    var size: Size = .small
    var milk:Milk = .almond
    var sugar: Int = 0
    var Iced:Bool = false
    var specialRequest: String?
    
    func calculatePrice(isFree: Bool = false) -> Double {
        
        if isFree {
            return 0.0
        }
        
        var price = size.basePrice
        let taxRate = 0.08
        
        
        if milk == .oat {
            price += 2.5
        }
        if milk == .whole
        {
            price += 3.5
            
        }
        if milk == .almond {
            price += 1.5
        }
        return price + (price * taxRate)
    }
}
