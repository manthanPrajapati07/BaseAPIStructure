//
//  Utils.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import Foundation

enum AppUrl: String {
    case baseUrl = "https://www.apicountries.com/countries"

    var url: URL {
        return URL(string: self.rawValue)!
    }
}


enum APIError: Error{
    case noInternet
    case invalidResponse
    case serverError(statusCode: Int)
    case invalidData
    case decodingError
    case underlying(Error)
}

