//
//  ProfilesViewController.swift
//  Tabbar_WebServices_Assingment
//
//  Created by Mac on 04/10/25.
//

import UIKit

class ProfilesViewController: UIViewController {

    @IBOutlet weak var profileCollectionView: UICollectionView!
    
    var url : URL?
    var urlRequest : URLRequest?
    var urlSession : URLSession?
    
    var profiles : [Profiles] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()

        initiateCollection()
        registerCell()
        jsonSerialization()
    }

    func initiateCollection(){
        profileCollectionView.dataSource = self
        profileCollectionView.delegate = self
    }
    
    func registerCell(){
        let uiNib = UINib(nibName: "ProfilesCollectionViewCell", bundle: nil)
        profileCollectionView.register(uiNib, forCellWithReuseIdentifier: "ProfilesCollectionViewCell")
    }
    
    func jsonSerialization(){
        url = URL(string: Constants.apiUrl)
        
        urlRequest = URLRequest(url: url!)
        urlRequest?.httpMethod = "GET"
        
        urlSession = URLSession(configuration: .default)
        let dataTask = urlSession?.dataTask(with: urlRequest!) { data, res, err in
            print(data!)
            print(res!)
            print(err as Any)
            
            let apiResponse = try! JSONSerialization.jsonObject(with: data!) as! [[String : Any]]
            for eachUser in apiResponse{
                let extractedId = eachUser["id"] as! Int
                let extractedName = eachUser["name"] as! String
                let extractedEmail = eachUser["email"] as! String
                let extractedGender = eachUser["gender"] as! String
                let extractedStatus = eachUser["status"] as! String
                
                let extractedProfiles = Profiles(id: extractedId, name: extractedName, email: extractedEmail, gender: extractedGender, status: extractedStatus)
                
                self.profiles.append(extractedProfiles)
                
                print(self.profiles)
            }
            
            DispatchQueue.main.async {
                self.profileCollectionView.reloadData()
            }
            
        }
        dataTask?.resume()
    }
}

extension ProfilesViewController : UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.profiles.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = self.profileCollectionView.dequeueReusableCell(withReuseIdentifier: "ProfilesCollectionViewCell", for: indexPath) as! ProfilesCollectionViewCell
        
        let extractedData = self.profiles[indexPath.row]
        cell.idLbl.text = "\(extractedData.id)"
        cell.nameLbl.text = extractedData.name
        cell.emailLbl.text = extractedData.email
        cell.genderLbl.text = extractedData.gender
        cell.statusLbl.text = extractedData.status
        
        return cell
    }
}

extension ProfilesViewController : UICollectionViewDelegate{
    
}

extension ProfilesViewController : UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing : CGFloat = 10
        let itemPerRow : CGFloat = 2
        let totalSpacing = (itemPerRow - 1) * spacing
        let cellWidth = (collectionView.frame.width - totalSpacing) / itemPerRow
        return CGSize(width: cellWidth, height: 210.0)
    }
}
