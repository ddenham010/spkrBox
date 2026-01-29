//
//  OrderConfirmationView.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/15/25.
//

import SwiftUI

struct OrderConfirmationView: View {
    let coffee: Coffee
    let customerName: String

    //TODO: 5.3.1 add a variable called rewardVM using @EnvironmentObject with parameter RewardViewModel
    #warning("will have an error, going to fix in task 6")
    @EnvironmentObject var rewardVM: RewardViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        
        ZStack{

          
            VStack{
            
                Image(.brandName)
                    .resizable()
                    .scaledToFit()
                    .padding()
                Spacer()
                
              }
          
            Rectangle()
                .padding()
                .frame(height: 400)
                .clipShape(RoundedRectangle(cornerRadius: CGFloat(100)))
                .background(
                    RoundedRectangle(cornerRadius: CGFloat(75)).fill(Color.black)
                        .stroke(Color.yellow, lineWidth: 10)
                    
                )
            
            VStack{
                
                let total = coffee.calculatePrice(isFree: rewardVM.hasPendingFreeCoffee)

                Text("Time to Sip \(customerName)! \nWe're brewing \(coffee.size.rawValue) \(coffee.name) coffee, with \(coffee.milk.rawValue) milk.")
                    .foregroundColor(Color.orange)
                    .bold()
                
                
                    
                if let specialRequest = coffee.specialRequest {
                    Text("You requested some \(specialRequest)")
                        .foregroundStyle(.orange)
                }
                
                if rewardVM.hasPendingFreeCoffee {
                    Text( " Free Reward Applied! Enjoy Your Drink ")
                        .foregroundColor(.green)
                        .font(.subheadline)
                    
                } else {
                    Text("Here's your total amount of $\(total, specifier: "%.2f")." )
                        .foregroundColor(Color.orange)
                }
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
                Text(" \(rewardVM.progressText) until Free reward \nYou have \(rewardVM.reward.availableRewards) rewards available")
                    .foregroundColor(.green)
                
                Image(.logo)
                    .resizable()
                    .frame(width: 100, height: 100)
                Button("Done") {
                    if rewardVM.hasPendingFreeCoffee {
                        rewardVM.hasPendingFreeCoffee = false
                    }

                }
                
                
            }
            
            
            //TODO: 6.4 Call rewardVM.buyCoffee(coffee) when confirming an order. You want the reward to be updated as soon as the order screen opens, add modifier .onAppear to do this action.
            
            .onAppear {
                rewardVM.buyCoffee(coffee: coffee)
            }
#warning("preview will crash soon as you add this.")
        }
    }
   
}


#Preview {
    OrderConfirmationView(coffee: Coffee(name: "PureLatte", assetName: "purelatte"), customerName: "Jonny Quest")
        .environmentObject(RewardViewModel())
    #warning("add this line to fix warning above")
}
