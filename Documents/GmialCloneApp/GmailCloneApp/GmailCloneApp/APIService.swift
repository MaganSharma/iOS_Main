//
//  APIService.swift
//  GmailCloneApp
//
//  Created by Magan on 17/04/26.
//

import Foundation
class APIService {
    
    static let shared = APIService() // Singleton
    
    func fetchVenues(completion: @escaping ([Venue]) -> Void) {
        
        let urlString = "https://api.foursquare.com/v2/venues/search?ll=40.7484,-73.9857&oauth_token=NPKYZ3WZ1VYMNAZ2FLX1WLECAWSMUVOQZOIDBN53F3LVZBPQ&v=20180616"
        
        guard let url = URL(string: urlString) else {
            completion(self.mockData())
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            
            guard let data = data, error == nil else {
                DispatchQueue.main.async {
                    completion(self.mockData()) // fallback
                }
                return
            }
            
            do {
                let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
                
                let response = json?["response"] as? [String: Any]
                let venues = response?["venues"] as? [[String: Any]] ?? []
                
                let result = venues.compactMap { item -> Venue? in
                    guard let id = item["id"] as? String,
                          let name = item["name"] as? String else {
                        return nil
                    }
                    return Venue(id: id, name: name)
                }
                
                DispatchQueue.main.async {
                    completion(result)
                }
                
            } catch {
                DispatchQueue.main.async {
                    completion(self.mockData())
                }
            }
            
        }.resume()
    }
    
    // Mock fallback
    private func mockData() -> [Venue] {
        return [
            Venue(id: "1", name: "Mock Cafe"),
            Venue(id: "2", name: "Mock Gym"),
            Venue(id: "3", name: "Mock Restaurant")
        ]
    }
}
