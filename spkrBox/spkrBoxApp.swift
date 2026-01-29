//
//  spkrBoxApp.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/12/25.
//

import SwiftUI

@main
struct spkrBoxApp: App {
    @StateObject var rewardVM = RewardViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(rewardVM)
        }
    }
}
