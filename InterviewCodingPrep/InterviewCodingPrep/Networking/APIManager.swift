//
//  APIManager.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import Foundation

final class APIManager {
    
    static let shared = APIManager()
    private init(){}
    
    typealias completionHandler = (Result<[[String: Any]], APIError>) -> Void
    
    func fetchDataWith( _url: AppUrl = AppUrl.baseUrl, completion: @escaping completionHandler){
        if !NetworkMonitor.shared.isNetworkAvailable(){
            completion(.failure(APIError.noInternet))
            return
        }
        let task = URLSession.shared.dataTask(with: _url.url) { Data, Responce, error in
            if let error = error{
                completion(.failure(APIError.underlying(error)))
                return
            }
            guard let httpResponse = Responce as? HTTPURLResponse else {
                completion(.failure(APIError.invalidResponse))
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(APIError.serverError(statusCode: httpResponse.statusCode)))
                return
            }
            
            if let data = Data {
                do {
                    let json = try JSONSerialization.jsonObject(with: data, options: [])
                    if let dict = json as? [[String: Any]] {
                        completion(.success(dict))
                    }else{
                        completion(.failure(APIError.decodingError))
                    }
                }
                catch{
                    completion(.failure(.underlying(error)))
                }
            }
        }
        task.resume()
    }
}
