//
//  ProspectsView.swift
//  HotProspect
//
//  Created by Ryan on 16/4/23.
//

import CodeScanner
import SwiftUI
import UserNotifications

struct ProspectsView: View {
    
    enum FilterType {
        case none, contacted, uncontacted
    }
    
    let filterType : FilterType
    @EnvironmentObject var prospects : Prospects
    @State private var isScannerShowing = false
    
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
                    .swipeActions {
                        if prospect.isContacted {
                            Button {
                                prospects.toggle(prospect)
                            } label: {
                                Label("Uncontacted", systemImage: "person.crop.circle.fill.badge.xmark")
                            }
                            .tint(.blue)

                        } else {
                            Button {
                                prospects.toggle(prospect)
                            } label: {
                                Label("Contacted", systemImage: "person.crop.circle.fill.badge.checkmark")
                            }
                            .tint(.green)
                            
                            Button {
                                addNotification(for: prospect)
                            } label: {
                                Label("Remaind Me", systemImage: "bell")
                            }
                            .tint(.orange )
                        }
                    }
                }
            }
            .navigationTitle(title)
            .toolbar {
                Button {
                    isScannerShowing = true
                } label: {
                    Label("Scan QR", systemImage: "qrcode.viewfinder")
                }
            }
            .sheet(isPresented: $isScannerShowing) {
                CodeScannerView(codeTypes: [.qr], completion: handleScan)
            }
        }
    }
    
    func handleScan(result : Result<ScanResult,ScanError>) {
        isScannerShowing = false
        switch result {
        case .success(let result):
            let details = result.string.components(separatedBy: "\n")
            guard details.count == 2 else { return }
            let person = Prospect()
            person.name = details[0]
            person.emailAddress = details[1]
            prospects.add(person)
            
        case .failure(let failure):
            print("Scanning failed \(failure.localizedDescription)")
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
    
    func addNotification(for prospect: Prospect) {
        let center = UNUserNotificationCenter.current()
        
        let addRequest = {
            let content = UNMutableNotificationContent()
            content.title = ("Contact \(prospect.name)")
            content.subtitle = (prospect.emailAddress)
            content.sound = UNNotificationSound.default
            
            var dateComponents = DateComponents()
            dateComponents.hour = 9
            
//            let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
            let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
            
            let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
            center.add(request)
        }
        
        center.getNotificationSettings { settings in
            if settings.authorizationStatus == .authorized {
                addRequest()
            } else {
                center.requestAuthorization(options: [.badge,.sound,.alert]) { success, error in
                    if success {
                        addRequest()
                    } else {
                        // Request Denied
                        print("Access Denied")
                    }
                }
            }
        }
    }
}

struct ProspectsView_Previews: PreviewProvider {
    static var previews: some View {
        ProspectsView(filterType: .none)
            .environmentObject(Prospects())
    }
}
