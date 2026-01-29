//
//  ContentView.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/12/25.
//

import SwiftUI

struct ContentView: View {
   //TODO: 5.1 add @StateObject called rewardVM of type RewardViewModel
    #warning("error will appear, don't worry we about to fix it im task 6. This error appears beacause @StateObject only works with types that conform to ObservableObject")
    @StateObject var rewardVM = RewardViewModel()
    
    var Coffees: [Coffee] = [
    Coffee(name: "Green Latte", assetName: "greenLatte"),
    Coffee(name: "Latte", assetName: "Latte"),
    Coffee(name: "Pure Latte", assetName: "pureLatte"),
    Coffee(name: "Coffee", assetName: "rCoffee")]
    
    
    var body: some View {
        
        Text("Thug Life")
        
        NavigationStack{
           
            Image(.brandName)
                .resizable()
                .scaledToFit()
                .padding()

            ScrollView(.horizontal) {
              
                
                VStack {
                    
                    HStack(spacing: 50) {
                        
                        ForEach(Coffees, id: \.self) {coffee in
                            NavigationLink {
                                CustomizationView(coffee: coffee)
                                //TODO: 5.2.1 Pass rewardVM into CustomizationView using .enviromentObject
                                    .environmentObject(rewardVM)
                                
                            } label: {
                                CoffeeTile(coffee: Coffee(name:
                                                            coffee.name, assetName:
                                                            coffee.assetName))
                                
                            }
                        }
                       
                    }
                //TODO: 5.5 add a navigation link placeholder to RewardView. This will show your rewards.
                   
                }
            }
            NavigationLink(destination: RewardView().environmentObject(rewardVM)) {
                                   Label("View Rewards", systemImage: "cup.and.saucer.fill")
                                   
                               }
        }
 
    }
       
}
    


#Preview {
    ContentView()
}
