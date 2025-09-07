//
//  DataModels.swift
//  test25090704
//
//  Created by 黃庭璋 on 2025/9/7.
//

import Foundation

// MARK: - 基礎資料模型
struct User: Codable {
    let id: Int
    let name: String
    let email: String?
    let profile: UserProfile?
    let contacts: [Contact]
}

struct UserProfile: Codable {
    let age: Int
    let city: String
    let preferences: UserPreferences
}

struct UserPreferences: Codable {
    let theme: String
    let notifications: Bool
    let languages: [String]
}

struct Contact: Codable {
    let type: String
    let value: String
    let isPrimary: Bool
}

// MARK: - 複雜巢狀結構模型
struct Company: Codable {
    let id: Int
    let name: String
    let departments: [Department]
    let headquarters: Address
}

struct Department: Codable {
    let id: Int
    let name: String
    let employees: [Employee]
    let manager: Employee?
}

struct Employee: Codable {
    let id: Int
    let name: String
    let position: String
    let salary: Double?
    let personalInfo: PersonalInfo
}

struct PersonalInfo: Codable {
    let address: Address
    let emergencyContact: EmergencyContact
    let skills: [Skill]
}

struct Address: Codable {
    let street: String
    let city: String
    let zipCode: String
    let country: String
}

struct EmergencyContact: Codable {
    let name: String
    let relationship: String
    let phone: String
}

struct Skill: Codable {
    let name: String
    let level: Int
    let certified: Bool
}

// MARK: - 錯誤處理相關模型
struct Product: Codable {
    let id: Int
    let name: String
    let price: Double
    let categoryId: Int  // 使用 ID 而不是直接參照
    let categoryName: String  // 添加類別名稱
    let tags: [String]
}

struct ProductCategory: Codable {
    let id: Int
    let name: String
    let parentId: Int?  // 使用 parent ID 而不是直接參照
}

// MARK: - 深層巢狀模型
struct Organization: Codable {
    let id: Int
    let name: String
    let type: String
    let regions: [Region]
    let metadata: OrganizationMetadata
}

struct Region: Codable {
    let id: Int
    let name: String
    let countries: [Country]
    let regionalManager: Manager
}

struct Country: Codable {
    let id: Int
    let name: String
    let code: String
    let cities: [City]
}

struct City: Codable {
    let id: Int
    let name: String
    let population: Int
    let districts: [District]
}

struct District: Codable {
    let id: Int
    let name: String
    let type: String
    let buildings: [Building]
}

struct Building: Codable {
    let id: Int
    let name: String
    let address: String
    let floors: [Floor]
}

struct Floor: Codable {
    let number: Int
    let type: String
    let rooms: [Room]
}

struct Room: Codable {
    let id: Int
    let number: String
    let type: String
    let occupants: [Person]
}

struct Person: Codable {
    let id: Int
    let firstName: String
    let lastName: String
    let age: Int
    let contact: ContactInfo
}

struct ContactInfo: Codable {
    let email: String
    let phone: String
    let address: DetailedAddress
}

struct DetailedAddress: Codable {
    let street: String
    let buildingNumber: String
    let floor: Int
    let room: String
    let zipCode: String
}

struct Manager: Codable {
    let id: Int
    let name: String
    let department: String
    let experience: Int
}

struct OrganizationMetadata: Codable {
    let founded: String
    let employees: Int
    let revenue: Double
    let tags: [String]
}

// MARK: - 型別轉換問題相關模型
struct FlexibleUser: Codable {
    let id: Int
    let name: String
    let profile: FlexibleProfile?
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 處理可能是字串或整數的 ID
        if let idInt = try? container.decode(Int.self, forKey: .id) {
            id = idInt
        } else if let idString = try? container.decode(String.self, forKey: .id),
                  let idFromString = Int(idString) {
            id = idFromString
        } else {
            throw DecodingError.dataCorruptedError(forKey: .id, in: container, debugDescription: "ID 必須是整數或可轉換的字串")
        }
        
        name = try container.decode(String.self, forKey: .name)
        profile = try? container.decode(FlexibleProfile.self, forKey: .profile)
    }
    
    enum CodingKeys: String, CodingKey {
        case id, name, profile
    }
}

struct FlexibleProfile: Codable {
    let age: Int
    let preferences: FlexiblePreferences
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 處理可能是字串或整數的年齡
        if let ageInt = try? container.decode(Int.self, forKey: .age) {
            age = ageInt
        } else if let ageString = try? container.decode(String.self, forKey: .age),
                  let ageFromString = Int(ageString) {
            age = ageFromString
        } else {
            age = 0 // 預設值
        }
        
        preferences = try container.decode(FlexiblePreferences.self, forKey: .preferences)
    }
    
    enum CodingKeys: String, CodingKey {
        case age, preferences
    }
}

struct FlexiblePreferences: Codable {
    let notifications: Bool
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 處理可能是字串或布林值的通知設定
        if let notificationsBool = try? container.decode(Bool.self, forKey: .notifications) {
            notifications = notificationsBool
        } else if let notificationsString = try? container.decode(String.self, forKey: .notifications) {
            notifications = notificationsString.lowercased() == "true"
        } else {
            notifications = false // 預設值
        }
    }
    
    enum CodingKeys: String, CodingKey {
        case notifications
    }
}

// MARK: - null 值安全處理模型
struct NullSafeUser: Codable {
    let id: Int
    let name: String?
    let email: String?
    let profile: UserProfile?
    let contacts: [Contact]?
}
