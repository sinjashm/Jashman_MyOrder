//
//  OrdersViewModel.swift
//  Jashman_MyOrder
//
//  Created by Jashman Singh on 15/10/25.
//

import CoreData
import SwiftUI

final class OrdersViewModel: ObservableObject {
    @Published var orders: [CoffeeOrder] = []

    let context: NSManagedObjectContext

    init(context: NSManagedObjectContext = Persistance().container.viewContext) {
        self.context = context
        fetchOrders()
    }

    func fetchOrders() {
        let request: NSFetchRequest<CoffeeOrder> = CoffeeOrder.fetchRequest()
        request.sortDescriptors = [
            NSSortDescriptor(keyPath: \CoffeeOrder.timestamp, ascending: false)
        ]
        do {
            orders = try context.fetch(request)
        } catch {
            print("fetch error:", error)
        }
    }

    func add(type: String, size: String, quantity: String) {
        let o = CoffeeOrder(context: context)
        o.id = UUID()
        o.coffee_type = type
        o.coffee_size = size
        o.coffee_quantity = quantity.isEmpty ? "1" : quantity
        o.timestamp = Date()
        do {
            try context.save()
            fetchOrders()
        } catch {
            print("save error:", error)
        }
    }

    func updateQuantity(for order: CoffeeOrder, to newQty: String) {
        order.coffee_quantity = newQty.isEmpty ? "1" : newQty
        do {
            try context.save()
            fetchOrders()
        } catch {
            print("update error:", error)
        }
    }

    func delete(at offsets: IndexSet) {
        for i in offsets { context.delete(orders[i]) }
        do {
            try context.save()
            fetchOrders()
        } catch {
            print("delete error:", error)
        }
    }
}
