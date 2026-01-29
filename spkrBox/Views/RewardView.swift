//
//  RewardView.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/23/25.
//

import SwiftUI

//display reward progress to users

struct RewardView: View {
    
    //TODO: 7.1 add property to access RewardViewModel using @EnvironmentObject
    @EnvironmentObject var rewardVM: RewardViewModel
    
    var body: some View {
        VStack(spacing: 20){
            Text("Brew Reward")
                .font(.largeTitle)
                .bold()
            
            Text("Track Your Progress")
                .padding(.horizontal)
            Spacer(minLength: 12)
            
            VStack(spacing: 12){
                Text("You have \(rewardVM.progressText)")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                Text("Buy any Coffee")
                    .font(.subheadline)
                    
                
                Text("Free coffees availble: \(rewardVM.reward.availableRewards)")
                ZStack(alignment: .leading)
                {
                    Rectangle()
                        .frame(width: 300, height: 40)
                        .opacity(0.3)
                        .foregroundColor(.gray)
                    
                    Rectangle()
                        .frame(width: CGFloat(rewardVM.progress) * 300, height: 40)
                        .foregroundColor(.green)
                        .animation(.easeInOut, value: rewardVM.progress)
                }
                .cornerRadius(10)
                Spacer()
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Button("Redeem Free Coffee") {
                    rewardVM.redeemReward()
                }
                .padding()
                .foregroundColor(.white)
                .background(Color.orange)
                .cornerRadius(10)
                .disabled(rewardVM.reward.availableRewards == 0)
                
                if rewardVM.showRedemptionMessage {
                    Text("Reward Redeemed!")
                        .foregroundColor(.green)
                        .font(.headline)
                        .transition(.opacity)
                        .padding(.top, 10)
                }
            }
            
        }
        .padding()
    }
        
        
}

#Preview {
    RewardView().environmentObject(RewardViewModel())
}
