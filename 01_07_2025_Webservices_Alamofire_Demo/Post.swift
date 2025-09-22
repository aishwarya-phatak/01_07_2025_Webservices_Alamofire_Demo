//
//  Post.swift
//  01_07_2025_Webservices_Alamofire_Demo
//
//  Created by Vishal Jagtap on 22/09/25.
//

struct Post : Decodable{
    var userId : Int
    var id : Int
    var title : String
    var body : String
    
    enum CodingKeys: CodingKey {
        case userId
        case id
        case title
        case body
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userId = try container.decode(Int.self, forKey: .userId)
        self.id = try container.decode(Int.self, forKey: .id)
        self.title = try container.decode(String.self, forKey: .title)
        self.body = try container.decode(String.self, forKey: .body)
    }
}
