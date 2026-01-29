//
//  DetailsViewController.swift
//  SuperKahramanKitabi
//
//  Created by Melike on 13.09.2024.
//

import UIKit

class DetailsViewController: UIViewController {
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var label: UILabel!
    var selectedPrincessName = ""
    var selectedPrincessImage = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        imageView.image = UIImage(named: selectedPrincessImage)
        label.text = selectedPrincessName
    }
}
