//
//  SettingViewController.swift
//  Tabbar_WebServices_Assingment
//
//  Created by Mac on 04/10/25.
//

import UIKit

class SettingViewController: UIViewController {

    @IBOutlet weak var modeLbl: UILabel!
    @IBOutlet weak var modeChangeSwtch: UISwitch!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        overrideUserInterfaceStyle = .light
        modeChangeSwtch.isOn = false
    }

    @IBAction func modeSwitch(_ sender: UISwitch) {
        if sender.isOn{
            overrideUserInterfaceStyle = .dark
        }else{
            overrideUserInterfaceStyle = .light
        }
    }
}
