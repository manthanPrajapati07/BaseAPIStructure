//
//  FevCountryVC.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import UIKit

class FevCountryVC: UIViewController {
    
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var searchBar: UISearchBar!
    
    private var arrFevCountryData : [FavoriteCountry] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Favourite Countries"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .inline
        setUpCollectionView()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchFavouriteCountries()
    }
    
    private func setUpCollectionView(){
        tblView.delegate = self
        tblView.dataSource = self
        tblView.contentInsetAdjustmentBehavior = .always
        tblView.isHidden = true
    }
    
    
    private func fetchFavouriteCountries(){
        arrFevCountryData = DataBaseManager.shared.fetchFavorites()
        tblView.reloadData()
        tblView.isHidden = false
    }
    
    
}

extension FevCountryVC: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        arrFevCountryData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tblView.dequeueReusableCell(withIdentifier: ClvCountryListCell.identifire, for: indexPath) as! ClvCountryListCell
        cell.coreDataCountry = arrFevCountryData[indexPath.row]
        cell.removeFevTapped = {[weak self] country in
            guard let self else{return}
            DataBaseManager.shared.deleteFavorite(country) { success in
                DispatchQueue.main.async {
                    self.fetchFavouriteCountries()
                    isUnFevTap?(true)
                }
            }
        }
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
}
