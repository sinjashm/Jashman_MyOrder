//
//  RootView.swift
//  Jashman_MyOrder
//
//  Created by Jashman Singh on 01/10/25.
//

import Foundation
import SwiftUI

struct Order:Identifiable {
    var id = UUID()
    var type: String
    var size: String
    var quantity: String
    
}

struct RootView: View {
    
    @StateObject private var vm = OrdersViewModel()
    
    var coffeeType = ["Dark Roast","Original Blend","Vanilla","Iced Coffee","Iced Latte"]
    var coffeesizes = ["Small","Medium","Large"]
    
    @State private var username : String = ""
    @State private var selectedCoffeType = "Dark Roast"
    @State private var selectedSize: String = "Small"
    @State private var path = NavigationPath()
    
    @State private var goToOrders = false
    
    var body: some View{
        NavigationStack(path: $path) {
            VStack(spacing: 8) {
                HStack {
                    Spacer()
                    NavigationLink {
                        OrderListView(vm: vm)
                    } label: {
                        Image(systemName: "list.bullet")
                            .imageScale(.large)
                            .padding(8)
                    }
                }
                Text("Welcome To the coffee Shop!!")
                    .font(.title.bold())
                Text("Please place a coffee order below:")
                    .font(.title)
                HStack{
                    Text("Please choose the coffee type")
                    Picker("", selection: $selectedCoffeType){
                        ForEach(coffeeType, id: \.self){
                            Text($0)
                        }
                    }
                }.padding()
                Text("Please Choose the size")
                Picker("", selection: $selectedSize) {
                    ForEach(coffeesizes ,  id: \.self){size in Text(size)
                    }
                }.pickerStyle(.segmented)
                    .padding()
                Text("Please enter the number of Coffee orders")
                TextField("eg 1 cup, 2 cups, etc.",
                          text: $username).padding()
            }
            
            Button("Save Order") {
                vm.add(type: selectedCoffeType, size: selectedSize, quantity: username)
                username = ""
            }
            .padding()
            
                
            NavigationLink("View Orders") { OrderListView(vm: vm) }
            
        }.navigationTitle("Order Coffee")
    }

}


#Preview {
    RootView()
}
