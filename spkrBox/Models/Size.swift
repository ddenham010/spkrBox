//
//  Size.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/15/25.
//

import Foundation
enum Size: String, CaseIterable {
    case small
    case medium
    case large
    
    var basePrice: Double {
        switch self {
        case .small:
            return 8.0
        case .medium:
            return 9.5
        case .large:
            return 10
        }
    }
}

