//
//  ClvCountryListCell.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import UIKit

class ClvCountryListCell: UITableViewCell{
    
    static let identifire = "ClvCountryListCell"
    
    @IBOutlet weak var imgFlag: UIImageView!
    @IBOutlet weak var lblPopulationCount: UILabel!
    @IBOutlet weak var lblRegion: UILabel!
    @IBOutlet weak var lblCapital: UILabel!
    @IBOutlet weak var lblCountryName: UILabel!
    @IBOutlet weak var btnFevClick: UIButton!
    
    var fevButtonTapped: (([String: Any]) -> Void)?
    var removeFevTapped: ((FavoriteCountry) -> Void)?
    
    var ApiCountryData: [String: Any]? {
        didSet {
            setUpDataFromAPI()
        }
    }
    
    var coreDataCountry: FavoriteCountry? {
        didSet {
            setUpDataFromCoreData()
        }
    }
    
    private func setUpDataFromAPI() {
        guard let country = ApiCountryData else { return }
        
        let isFev = DataBaseManager.shared.isFavorite(country: country)
        btnFevClick.setImage(UIImage(systemName: isFev ? "hand.thumbsup.fill" : "hand.thumbsup"), for: .normal)
        lblCountryName.text = country["name"] as? String
        lblCapital.text = country["capital"] as? String
        lblRegion.text = country["region"] as? String
        if let population = country["population"] as? Int {
            lblPopulationCount.text = "\(population)"
        }
        
        if let flags = country["flags"] as? [String: Any],
           let pngUrlString = flags["png"] as? String,
           let pngUrl = URL(string: pngUrlString) {
            imgFlag.kf.setImage(with: pngUrl)
        }
    }
    
    
    private func setUpDataFromCoreData() {
        guard let country = coreDataCountry else { return }
        lblCountryName.text = country.name
        lblCapital.text = country.capital
        lblRegion.text = country.region
        lblPopulationCount.text = "\(country.population)"
        
        if let pngUrlString = country.flagUrl,
           let pngUrl = URL(string: pngUrlString) {
            imgFlag.kf.setImage(with: pngUrl)
        }
    }
    
    @IBAction func btnFevClicked(_ sender: UIButton) {
        if let country = ApiCountryData {
            fevButtonTapped?(country)
        } else if let country = coreDataCountry {
            removeFevTapped?(country)
        }
    }
    
}
