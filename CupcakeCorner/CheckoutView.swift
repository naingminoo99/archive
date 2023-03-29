//
//  CheckoutView.swift
//  CupcakeCorner
//
//  Created by Ryan on 28/3/23.
//

import SwiftUI

struct CheckoutView: View {
    
    @ObservedObject var order : Order
    
    @State var confirmationMsg = ""
    @State var showingConfirmation = false
    
    var body: some View {
        ScrollView {
            VStack {
                AsyncImage(url: URL(string: "https://hws.dev/img/cupcakes@3x.jpg"), scale: 3) { image in
                        image
                            .resizable()
                            .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 233)
                
                Text("Your total is \(order.cost,format : .currency(code: "USD"))")
                    .font(.title)
                
                Button("Place Order", action: {
                    Task {
                        await placeOrder()
                    }
                })
                .padding()
            }
        }
        .alert("Thank You!", isPresented: $showingConfirmation) {
            Button("OK", action: {})
        } message: {
            Text(confirmationMsg)
        }
        .navigationTitle("Check out")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func placeOrder() async {
        guard let encoded = try? JSONEncoder().encode(order) else {
            print("Cannot encode ")
            return
        }
        
        let url = URL(string: "https://reqres.in/api/cupcakes")!
        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpMethod = "POST"
        
        do {
            let (data, _) = try await URLSession.shared.upload(for: request, from: encoded)
            let decodedOrder = try? JSONDecoder().decode(Order.self, from: data)
            confirmationMsg = "Your order for \(decodedOrder!.quantity) x \(Order.types[decodedOrder!.type].lowercased()) cupcakes is on its way!"
            showingConfirmation = true
        }
        catch {
            print("Check out failed.")
        }
    }
}

struct CheckoutView_Previews: PreviewProvider {
    static var previews: some View {
        CheckoutView(order: Order())
    }
}
