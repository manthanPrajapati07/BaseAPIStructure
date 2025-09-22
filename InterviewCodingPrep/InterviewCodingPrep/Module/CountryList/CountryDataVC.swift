//
//  CountryDataVC.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import UIKit
import Kingfisher

var isUnFevTap: ((Bool)-> Void)?

class CountryDataVC: UIViewController {
    
    @IBOutlet private weak var tblView: UITableView!
    @IBOutlet private weak var serachBar: UISearchBar!
    
    private var arrCountryData : [[String:Any]] = [[:]]
    private var filteredData : [[String:Any]] = [[:]]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "All Countries"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .inline
        serachBar.delegate = self
        serachBar.showsCancelButton = true
        serachBar.placeholder = "Search Country" 
        
        setUpCollectionView()
        fetchCountryDetails()
        
        isUnFevTap = {sucess in
            if sucess {
                DispatchQueue.main.async {
                    self.fetchCountryDetails()
                }
            }
        }
    }
    
    private func setUpCollectionView(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.contentInsetAdjustmentBehavior = .always
        tblView.isHidden = true
    }
    
    
    private func fetchCountryDetails(){
        AppFunctions.shared.showLoader()
        APIManager.shared.fetchDataWith{[weak self] result in
            guard let self else{return}
            switch result{
            case .success(let data):
                self.arrCountryData = data
                self.filteredData = self.arrCountryData
                DispatchQueue.main.async {
                    self.tblView.isHidden = false
                    self.tblView.reloadData()
                }
                AppFunctions.shared.hideLoader()
                
            case .failure(let error):
                print(error.localizedDescription)
                DispatchQueue.main.async {
                    AppFunctions.shared.hideLoader()
                    switch error {
                    case .noInternet:
                        AppFunctions.shared.showAlert(message: KNoInternet)
                    default:
                        AppFunctions.shared.showAlert(message: error.localizedDescription)
                    }
                }
            }
        }
    }
}

extension CountryDataVC: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        filteredData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tblView.dequeueReusableCell(withIdentifier: ClvCountryListCell.identifire, for: indexPath) as! ClvCountryListCell
        cell.ApiCountryData = filteredData[indexPath.row]
        cell.fevButtonTapped = {[weak self]country in
            guard let self else{return}
            DataBaseManager.shared.addFavoritesTo(country) { sucess in
                DispatchQueue.main.async{
                    if sucess{
                        AppFunctions.shared.showAlert(message: KAddFav)
                        self.tblView.reloadData()
                    }else{
                        AppFunctions.shared.showAlert(message: KError)
                    }
                }
            }
        }
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
}
extension CountryDataVC: UISearchBarDelegate{
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String){
        if searchText.isEmpty{
            filteredData = self.arrCountryData
        }else{
            filteredData = self.arrCountryData.filter { country in
                if let name = country["name"] as? String{
                    return name.lowercased().contains(searchText.lowercased())
                }else{
                    return false
                }
            }
        }
        
        tblView.reloadData()
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        filteredData = self.arrCountryData
        tblView.reloadData()
        self.view.endEditing(true)
    }
}
