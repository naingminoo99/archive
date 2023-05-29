//
//  HomeView.swift
//  AnniverStory
//
//  Created by Ryan on 29/5/23.
//

import SwiftUI

struct HomeView: View {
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
                // 2 Image Stack
                HStack (spacing: 20) {
                    Image("person1")
                        .resizable()
                        .scaledToFill()
                        .clipShape(Circle())
                        .frame(width: 160, height: 160)
                    
                    Image("person2")
                        .resizable()
                        .scaledToFill()
                        .clipShape(Circle())
                        .frame(width: 150, height: 150)
                }
                .padding()
                
                Spacer()
                
                // Date Time LAbel
                Text("4 Years 2 Months")
                    .font(.largeTitle)
                    .padding()
                
                Spacer()
                
            } // End Of Wrap
            .padding()
            .navigationTitle("Together For")
        }
        
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
