//
//  ProspectsView.swift
//  HotProspect
//
//  Created by Ryan on 16/4/23.
//

import SwiftUI

struct ProspectsView: View {
    
    enum FilterType {
        case none, contacted, uncontacted
    }
    
    let filterType : FilterType
    @EnvironmentObject var prospects : Prospects
    
    var body: some View {
        NavigationView {
            List {
                ForEach(filteredProspects) {prospect in
                    VStack(alignment: .leading){
                        Text(prospect.name)
                            .font(.headline)
                        Text(prospect.emailAddress)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle(title)
            .toolbar {
                Button {
                    let prospect = Prospect()
                    prospect.name = "Naing Min Oo"
                    prospect.emailAddress = "naingminoo.ryan@gmail.com"
                    prospects.people.append(prospect)
                    
                } label: {
                    Label("Scan QR", systemImage: "qrcode.viewfinder")
                }
            }
        }
    }
    
    var title : String {
        switch filterType {
        case .none:
            return "Everyone"
        case .contacted:
            return "Contacted"
        case .uncontacted:
            return "Uncontacted"
        }
    }
    
    var filteredProspects : [Prospect] {
        switch filterType {
        case .none:
            return prospects.people
        case .contacted:
            return prospects.people.filter { $0.isContacted }
        case .uncontacted:
            return prospects.people.filter {!$0.isContacted }
        }
    }
}

struct ProspectsView_Previews: PreviewProvider {
    static var previews: some View {
        ProspectsView(filterType: .none)
            .environmentObject(Prospects())
    }
}
