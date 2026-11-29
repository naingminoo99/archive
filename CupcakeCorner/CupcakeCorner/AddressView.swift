//
//  AddressView.swift
//  CupcakeCorner
//
//  Created by Ryan on 28/3/23.
//

import SwiftUI

struct AddressView: View {
    
    @ObservedObject var order : Order
    
    var body: some View {
        Form {
            Section {
                TextField("Name", text: $order.name)
                TextField("Street address", text: $order.street)
                TextField("City", text: $order.city)
                TextField("ZipCode", text: $order.zip)
            }
            Section {
                NavigationLink("Check out") {
                    CheckoutView(order: order)
                }
            }
            .disabled(order.hasValidAddress == false)
        }
        .navigationTitle("Delivery details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AddressView_Previews: PreviewProvider {
    static var previews: some View {
        AddressView(order: Order())
    }
}
