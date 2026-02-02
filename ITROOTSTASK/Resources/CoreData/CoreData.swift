//
//  CoreData.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 1/30/26.
//


import Foundation
import UIKit
import CoreData
   

let appDelegate = UIApplication.shared.delegate as! AppDelegate
class CoreDataManger{
    let EntityName = "DBPOSTSMODEL"
    
    static let sharedCoreManger = CoreDataManger()
    
    
    var PostsDB: [PostsModelElement] = []
    func fetchPostsFromCoreData()-> [PostsModelElement]{
        let context = appDelegate.persistentContainer.viewContext
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: EntityName)
        do {
            let storedPosts = try context.fetch(fetchRequest)
            print(storedPosts)
            PostsDB = storedPosts.map {
                PostsModelElement(userID: $0.value(forKey: "userId") as? Int ?? 0, id: $0.value(forKey: "id") as? Int ?? 0, title: $0.value(forKey: "title") as? String ?? "", body: $0.value(forKey: "body") as? String ?? "")
            }
            return PostsDB
        } catch {
            print("❌ Failed to fetch from Core Data: \(error)")
            return []
            
        }
    }
    
    
    func savePostsToCoreData(items: [PostsModelElement]){
        for item in items {
            let context = appDelegate.persistentContainer.viewContext
            if !self.postsExists(title: item.title ?? "", in: context) {
                if let entity = NSEntityDescription.entity(forEntityName: EntityName, in: context) {
                    let postsObject = NSManagedObject(entity: entity, insertInto: context)
                    postsObject.setValue(item.id ?? 0, forKey: "id")
                    postsObject.setValue(item.userID ?? 0, forKey: "userId")
                    postsObject.setValue(item.title ?? "", forKey: "title")
                    postsObject.setValue(item.body ?? "", forKey: "body")
                    
                }
            } else {
                print("⚠️ Skipped duplicate post: \(item.id ?? 0)")
            }
            do {
                try context.save()
                print("✅ Saved posts to Core Data")
            } catch {
                print("❌ Failed to save: \(error)")
            }
        }
      
    }
    
    func postsExists(title: String, in context: NSManagedObjectContext) -> Bool {
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: EntityName)
        fetchRequest.predicate = NSPredicate(format: "title == %@", title)
        fetchRequest.fetchLimit = 1
        do {
            let count = try context.count(for: fetchRequest)
            return count > 0
        } catch {
            print("❌ Error checking for existing movie: \(error)")
            return false
        }
        
      
        
    }
    
   


}
