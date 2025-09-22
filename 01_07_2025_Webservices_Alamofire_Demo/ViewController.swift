//
//  ViewController.swift
//  01_07_2025_Webservices_Alamofire_Demo
//
//  Created by Vishal Jagtap on 22/09/25.
//

import UIKit
import Alamofire

class ViewController: UIViewController {

    var url : URL?
    var posts : [Post] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        parseJSON()
    }

    func parseJSON(){
        url = URL(string: Constants.urlString)
        AF.request(url!).response { response in
            print(response.response)
            print(response.data)
            print(response.error)
            
            print(response.result)
            
            self.posts = try! JSONDecoder().decode([Post].self, from: response.data!)
            print(self.posts)
        }
    }
}
