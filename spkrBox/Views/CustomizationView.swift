//
//  CustomizationView.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/14/25.
//

import SwiftUI

struct CustomizationView: View {
    @State var coffee: Coffee
    @State private var customerName: String = ""
    @State var showingSheet = false
    @State private var specialRequests: String = ""
    @State private var showSuccess = false
    @EnvironmentObject var rewardVM: RewardViewModel
    
    var body: some View {
        ScrollView{
            VStack{
                
                Image(.brandName)
                    .resizable()
                    .frame(width: 400, height: 25)
                    .padding()
                Spacer()
                
                VStack{
                    
                    Image(coffee.assetName)
                        .resizable()
                        .scaledToFit()
                        .padding()
                        .clipShape(RoundedRectangle(cornerRadius: CGFloat(75)))
                        .frame(width: 300, height: 300)
                    Text(coffee.name)
                    // .font(.custom(<#T##name: String##String#>, size: <#T##CGFloat#>))
                        .font(.largeTitle)
                        .foregroundStyle(.orange)
                        .bold()
                    
                    
                }
                
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: CGFloat(75)).fill(Color.black)
                        .stroke(Color.yellow, lineWidth: 10)
                )
                
                
                
                
                TextField("Name", text: $customerName)
                    .underline()
                    .padding()
                TextField("Special Request", text: $specialRequests)
                    .underline()
                    .padding()
                Text("Pick a size")
                    .bold()
                    .underline()
                Picker("Pick a size", selection: $coffee.size) {
                    ForEach(Size.allCases, id:\.self) {
                        Text($0.rawValue)
                    }
                }
                
                .pickerStyle(.segmented)
                .background(
                    RoundedRectangle(cornerRadius: CGFloat(75)).fill(Color.orange))
                .padding()
                Text("Type of Milk")
                    .bold()
                    .underline()
                Picker("Type of Milk", selection: $coffee.milk) {
                    ForEach(Milk.allCases, id:\.self) {
                        Text($0.rawValue)
                    }
                }
                
                .pickerStyle(.segmented)
                .background(
                    RoundedRectangle(cornerRadius: CGFloat(75)).fill(Color.orange))
                .padding()
                Stepper("Sugar: \(coffee.sugar)", value: $coffee.sugar, in: 0...3)
                    .background(
                        RoundedRectangle(cornerRadius: CGFloat(60)).fill(Color.orange))
                    .padding(15)
                Toggle("Iced", isOn: $coffee.Iced)
                    .background(
                        RoundedRectangle(cornerRadius: CGFloat(60)).fill(Color.orange))
                    .padding(15)
                
                Button("Start Brewing", systemImage: "cup.and.saucer")
                {
                    
                    updateOrder()
                    if rewardVM.hasPendingFreeCoffee {
                        
                        
                    } else {
                        rewardVM.addCoffeePurchase()
                        withAnimation {
                            showSuccess = true
                        }
                        
                        
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        showingSheet.toggle()
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        withAnimation {
                            showSuccess = false
                        }
                    }
                    
                }
                
                if showSuccess {
                    Text("Order successful! Your reward has been updated.")
                        .foregroundColor(.green)
                        .font(.subheadline)
                        .transition(.opacity)
                }
                
                
                
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
        .ignoresSafeArea()
        .padding()
        .background(Color(.systemBackground))
        .sheet(isPresented: $showingSheet) {
            OrderConfirmationView(coffee: coffee, customerName: customerName)
        //TODO: 5.2.2 Pass rewardVM into CustomizationView using .enviromentObject
                .environmentObject(rewardVM)
            
        }
    }
    func updateOrder() {
        if specialRequests != "" {
            coffee.specialRequest = specialRequests
        }
    }
   
}


#Preview {
    CustomizationView(coffee:Coffee(name: "pureLatte", assetName: "pureLatte"))
        .environmentObject(RewardViewModel())
}

 
