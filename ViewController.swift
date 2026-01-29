//
//  ViewController.swift
//  SuperKahramanKitabi
//
//  Created by Melike on 4.09.2024.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tableView: UITableView!
    var princessNames = [
        "Cindirella", "Snow White", "Aurora", "Ariel", "Belle",
        "Jasmine", "Tiana", "Mulan", "Pocahontas", "Rapunzel",
        "Elsa", "Anna", "Merida", "Moana", "Raya"
    ]
    var princessImageNames = [
            "Cindirella", "Snow White", "Aurora", "Ariel", "Belle",
            "Jasmine", "Tiana", "Mulan", "Pocahontas", "Rapunzel",
            "Elsa", "Anna", "Merida", "Moana", "Raya"
        ]
    
    var selectedName = ""
    var selectedImage = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return princessNames.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.textLabel?.text = princessNames[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            princessNames.remove(at: indexPath.row)
            princessImageNames.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: UITableView.RowAnimation.fade)
        }
    }
        
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedName = princessNames[indexPath.row]
        selectedImage = princessImageNames[indexPath.row]
        performSegue(withIdentifier: "toDetailsVC", sender: nil)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailsVC"{
            let destinationVC = segue.destination as! DetailsViewController
            destinationVC.selectedPrincessName = selectedName
            destinationVC.selectedPrincessImage = selectedImage
        }
    }

}

