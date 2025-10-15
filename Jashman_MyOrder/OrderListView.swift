//
//  OrderListView.swift
//  Jashman_MyOrder
//
//  Created by Jashman Singh on 01/10/25.
//

import SwiftUI
import CoreData

struct OrderListView: View {
    @ObservedObject var vm: OrdersViewModel

    @State private var editing: CoffeeOrder?
    @State private var newQty: String = ""

    var body: some View {
        VStack(alignment: .leading) {
            Text("List of placed Coffee Orders:")
                .font(.title2)
                .padding(.top)

            List {
                ForEach(vm.orders, id: \.objectID) { order in
                    HStack {
                        Text(order.coffee_type ?? "—").fontWeight(.semibold)
                        Spacer()
                        Text(order.coffee_size ?? "—")
                        Spacer()
                        Text(order.coffee_quantity ?? "—")
                    }
                    .swipeActions(edge: .leading) {
                        Button("Update") {
                            editing = order
                            newQty = order.coffee_quantity ?? ""
                        }
                        .tint(.blue)
                    }
                }
                .onDelete { offsets in
                    vm.delete(at: offsets)
                }
            }
            .animation(.default, value: vm.orders)
        }
        .padding(.horizontal)
        .navigationTitle("Orders")
        .toolbar { EditButton() } 
        .onAppear { vm.fetchOrders() }
        .sheet(item: $editing) { ord in
            VStack(spacing: 16) {
                Text("Update Quantity").font(.headline)
                TextField("Quantity", text: $newQty)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                HStack {
                    Button("Cancel") { editing = nil }
                    Spacer()
                    Button("Save") {
                        vm.updateQuantity(for: ord, to: newQty)
                        editing = nil
                    }
                }
            }
            .padding()
            .presentationDetents([.fraction(0.25)])
        }
    }
}
