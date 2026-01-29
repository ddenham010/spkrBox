//
//  CoffeeTile.swift
//  spkrBox
//
//  Created by Desmond Denham on 10/13/25.
//

import SwiftUI

struct CoffeeTile: View {
    var coffee: Coffee
    
    var body: some View {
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
                .foregroundStyle(.colorBrand)
                .bold()
            
            Text(" Thug Life")
        
            
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: CGFloat(75)).fill(Color.black)
                .stroke(Color.colorYellow, lineWidth: 10)
        )
        
        
        
        
    }
       
        
}

#Preview {
    CoffeeTile(coffee:Coffee(name: "Green Latte", assetName: "greenLatte"))
}
