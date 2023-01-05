//
//  HomeViewController.swift
//  AnniverStory
//
//  Created by Ryan on 5/1/23.
//

import UIKit

class HomeViewController: UIViewController {
    @IBOutlet weak var imgPerson1: UIImageView!
    @IBOutlet weak var imgPerson2: UIImageView!
    @IBOutlet weak var btnSortDate: UIBarButtonItem!
    
    enum DataFormat {
            case days,yearMonthDay,yearMonthDayHourMinute,hours,minutes,seconds
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        roundProfileImages()
        setUpDateSortMenu()
    }
    
    // Round the profile Images
    func roundProfileImages () {
        imgPerson1.layer.cornerRadius = imgPerson1.frame.size.width / 2 + 10
        imgPerson2.layer.cornerRadius = imgPerson2.frame.size.width / 2 + 10
        imgPerson1.clipsToBounds = true;
        imgPerson2.clipsToBounds = true;
    }
    
    // init UImenu for Sort Date Bar Button
    func setUpDateSortMenu() {
        
        let ymd = UIAction(title: "Y / M / D", image: nil) { (_) in
            self.updateDataFormat(format: .yearMonthDay)
        }
        let ymdhm = UIAction(title: "Y / M / D / H / M", image: nil) { (_) in
            self.updateDataFormat(format: .yearMonthDayHourMinute)
        }
        let day = UIAction(title: "Days", image: nil) { (_) in
            self.updateDataFormat(format: .days)
        }
        let hour = UIAction(title: "Hours", image: nil) { (_) in
            self.updateDataFormat(format: .hours)
        }
        let minute = UIAction(title: "Minutes", image: nil) { (_) in
            self.updateDataFormat(format: .minutes)
        }
        let seconds = UIAction(title: "Seconds", image: nil) { (_) in
            self.updateDataFormat(format: .seconds)
        }

        let menu = UIMenu(title: "Options", children: [ymd,ymdhm,day,hour,minute,seconds])
        btnSortDate.menu = menu
    }
    
    // Change Data Format
    func updateDataFormat(format:DataFormat) {
        
    }
}
