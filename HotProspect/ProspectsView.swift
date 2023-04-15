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
    
    var body: some View {
        NavigationView {
            Text("Hello, World!")
                .navigationTitle(title)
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
}

struct ProspectsView_Previews: PreviewProvider {
    static var previews: some View {
        ProspectsView(filterType: .none)
    }
}
