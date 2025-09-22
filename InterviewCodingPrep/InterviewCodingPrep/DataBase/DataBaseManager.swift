//
//  DataBaseManager.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import CoreData

final class DataBaseManager{
    static let shared = DataBaseManager()
    private init(){}
    
    typealias resultCompletion = (Bool)->()
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "FevCountryModel")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Unresolved error \(error)")
            }
        }
        return container
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    func saveContext(completion: resultCompletion) {
        if context.hasChanges {
            do {
                try context.save()
                completion(true)
            } catch {
                print("❌ Failed to save context: \(error)")
                completion(false)
            }
        }
    }
    
    func addFavoritesTo(_ country : [String:Any], completion: resultCompletion){
        let favorite = FavoriteCountry(context: context)
        favorite.name = country["name"] as? String
        favorite.capital = country["capital"] as? String
        favorite.region = country["region"] as? String
        favorite.population = Int64(country["population"] as? Int ?? 0)
        if let flags = country["flags"] as? [String: Any],
           let pngUrlString = flags["png"] as? String {
            favorite.flagUrl = pngUrlString
        }
        saveContext{ result in
            completion(result)
        }
    }
    
    func fetchFavorites() -> [FavoriteCountry]{
        let fetchRequest : NSFetchRequest<FavoriteCountry> = FavoriteCountry.fetchRequest()
        do{
            return try context.fetch(fetchRequest)
        }
        catch{
            return []
        }
    }
    
    func deleteFavorite(_ to : FavoriteCountry, completion: resultCompletion){
        context.delete(to)
        saveContext{ result in
            completion(result)
        }
    }
    func isFavorite(country: [String: Any]) -> Bool {
        let request: NSFetchRequest<FavoriteCountry> = FavoriteCountry.fetchRequest()
        if let name = country["name"] as? String {
            request.predicate = NSPredicate(format: "name == %@", name)
            do {
                let count = try context.count(for: request)
                return count > 0
            } catch {
                print(error.localizedDescription)
                return false
            }
        }
        return false
    }
    
}
