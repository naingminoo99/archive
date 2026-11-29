//
//  HomeView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject var appData : Together
    
    var body: some View {
        NavigationView {
            //            GeometryReader { geometry in
            //                VStack(spacing: 0) {
            //                    HStack (alignment: .center) {
            //                        Image("person1")
            //                            .resizable()
            //                            .scaledToFill()
            //                            .clipShape(Circle())
            //                            .frame(maxWidth: geometry.size.width * 0.25, maxHeight: geometry.size.height * 0.25)
            //
            //                        Image("person2")
            //                            .resizable()
            //                            .scaledToFill()
            //                            .clipShape(Circle())
            //                            .frame(maxWidth: geometry.size.width * 0.25, maxHeight: geometry.size.height * 0.25)
            //
            //                        Spacer()
            //                    }
            //                    .frame(maxHeight: geometry.size.height * 0.5)
            //                    .background(Color.green)
            //
            //                    Text("Bottom Half")
            //                        .frame(maxHeight: geometry.size.height * 0.5)
            //                        .background(Color.blue)
            //                }
            //                .frame(maxHeight: geometry.size.height)
            //            }
            // Wrap
            VStack {
                
                Spacer()
                Spacer()

                // 2 Image Stack
                HStack (spacing: 20) {
                    
                    PersonView(person: appData.person1)
                    
                    Image(systemName: "heart.fill")
                        .font(.headline)
                        .tint(.accentColor)
                                        
                    PersonView(person: appData.person2)

                }
                .padding()
                
                Spacer()
                
                // Date Time Label
                VStack (spacing: 20){
                    Text("Together for")
                        .font(.title)
                    Text("4 Years 2 Months")
                        .font(.largeTitle)
                }
                .padding()
                
                Spacer()
                Spacer()

            } // End Of Wrap
            .padding()
        }
        
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
