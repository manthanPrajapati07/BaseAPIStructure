//
//  FavoriteCountry+CoreDataProperties.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//
//

import Foundation
import CoreData


extension FavoriteCountry {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<FavoriteCountry> {
        return NSFetchRequest<FavoriteCountry>(entityName: "FavoriteCountry")
    }

    @NSManaged public var name: String?
    @NSManaged public var capital: String?
    @NSManaged public var region: String?
    @NSManaged public var population: Int64
    @NSManaged public var flagUrl: String?

}

extension FavoriteCountry : Identifiable {

}
