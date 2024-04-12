//
//  AppDelegate.swift
//  Jalan Jalan
//
//  Created by Ryan on 12/4/24.
//

import SwiftUI
import UIKit
import GooglePlaces

class AppDelegate: NSObject, UIApplicationDelegate {
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {
        GooglePlacesManager.setUp()
//        GMSPlacesClient.provideAPIKey("AIzaSyCWJAJwYBpf6OZCu5iUOT08BYxtVVK-NiA")
        UNUserNotificationCenter.current().delegate = self
        return true
    }
}


extension AppDelegate: UNUserNotificationCenterDelegate {
    
    func application(
        _ application: UIApplication,
        didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
    ) {

    }
    
    
    func application(
        _ application: UIApplication,
        didReceiveRemoteNotification userInfo: [AnyHashable: Any]
    ) async -> UIBackgroundFetchResult {
                
        return .newData
    }
    

    // Called when a user opens (taps or clicks) a notification.
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse
    ) async {

    }
}
