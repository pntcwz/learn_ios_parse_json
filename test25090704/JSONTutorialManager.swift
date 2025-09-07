//
//  JSONTutorialManager.swift
//  test25090704
//
//  Created by 黃庭璋 on 2025/9/7.
//

import Foundation

// MARK: - JSON 教學管理器
class JSONTutorialManager {
    
    // MARK: - 輸出回調
    private let appendOutput: (String) -> Void
    
    init(appendOutput: @escaping (String) -> Void) {
        self.appendOutput = appendOutput
    }
    
    // MARK: - 1. 基礎 JSON 組成示範
    func demonstrateBasicJSONComposition() {
        print("🎯 開始基礎 JSON 組成示範...")
        appendOutput("📚 基礎 JSON 組成示範")
        appendOutput("=" * 30)
        
        // 建立基礎使用者資料
        let userPreferences = UserPreferences(
            theme: "dark",
            notifications: true,
            languages: ["zh-TW", "en-US"]
        )
        
        let userProfile = UserProfile(
            age: 28,
            city: "台北",
            preferences: userPreferences
        )
        
        let contacts = [
            Contact(type: "phone", value: "0912-345-678", isPrimary: true),
            Contact(type: "email", value: "user@example.com", isPrimary: false)
        ]
        
        let user = User(
            id: 1,
            name: "張小明",
            email: "ming@example.com",
            profile: userProfile,
            contacts: contacts
        )
        
        // 編碼為 JSON
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let jsonData = try encoder.encode(user)
            
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print("✅ JSON 組成成功！")
                appendOutput("✅ 成功組成的 JSON：")
                appendOutput(jsonString)
                
                appendOutput("\n💡 JSON 組成要點：")
                appendOutput("   1. 使用 Codable 協定讓結構可編碼")
                appendOutput("   2. 設定 outputFormatting 讓輸出更美觀")
                appendOutput("   3. 巢狀結構會自動處理")
                appendOutput("   4. 陣列和可選值都能正確編碼")
            }
        } catch {
            print("❌ JSON 組成失敗：\(error)")
            appendOutput("❌ JSON 組成失敗：\(error.localizedDescription)")
        }
        
        appendOutput("✨ 基礎 JSON 組成示範完成！\n")
    }
    
    // MARK: - 2. 基礎 JSON 解析示範
    func demonstrateBasicJSONParsing() {
        print("🎯 開始基礎 JSON 解析示範...")
        appendOutput("📚 基礎 JSON 解析示範")
        appendOutput("=" * 30)
        
        let jsonString = """
        {
            "id": 2,
            "name": "李小華",
            "email": "hua@example.com",
            "profile": {
                "age": 25,
                "city": "高雄",
                "preferences": {
                    "theme": "light",
                    "notifications": false,
                    "languages": ["zh-TW"]
                }
            },
            "contacts": [
                {
                    "type": "email",
                    "value": "hua.work@example.com",
                    "isPrimary": true
                }
            ]
        }
        """
        
        appendOutput("📄 要解析的 JSON：")
        appendOutput(jsonString)
        
        // 解析 JSON
        guard let jsonData = jsonString.data(using: .utf8) else {
            appendOutput("❌ 無法轉換為 Data")
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let user = try decoder.decode(User.self, from: jsonData)
            
            print("✅ JSON 解析成功！")
            appendOutput("\n✅ 解析結果：")
            appendOutput("   用戶 ID: \(user.id)")
            appendOutput("   姓名: \(user.name)")
            appendOutput("   Email: \(user.email ?? "無")")
            appendOutput("   年齡: \(user.profile?.age ?? 0)")
            appendOutput("   城市: \(user.profile?.city ?? "未知")")
            appendOutput("   主題: \(user.profile?.preferences.theme ?? "預設")")
            appendOutput("   通知: \(user.profile?.preferences.notifications ?? false)")
            appendOutput("   語言: \(user.profile?.preferences.languages.joined(separator: ", ") ?? "無")")
            appendOutput("   聯絡方式數量: \(user.contacts.count)")
            
            if let firstContact = user.contacts.first {
                appendOutput("   主要聯絡方式: \(firstContact.type) - \(firstContact.value)")
            }
            
            appendOutput("\n💡 JSON 解析要點：")
            appendOutput("   1. 確保資料結構符合 Codable 協定")
            appendOutput("   2. JSON 鍵名需與屬性名稱一致")
            appendOutput("   3. 使用可選型別處理可能缺失的欄位")
            appendOutput("   4. 巢狀物件會自動遞迴解析")
            
        } catch {
            print("❌ JSON 解析失敗：\(error)")
            appendOutput("❌ JSON 解析失敗：\(error.localizedDescription)")
            
            if let decodingError = error as? DecodingError {
                appendOutput("   詳細錯誤：\(decodingError)")
            }
        }
        
        appendOutput("✨ 基礎 JSON 解析示範完成！\n")
    }
    
    // MARK: - 3. 複雜巢狀結構示範
    func demonstrateComplexNestedStructure() {
        print("🎯 開始複雜巢狀結構示範...")
        appendOutput("📚 複雜巢狀結構示範")
        appendOutput("=" * 30)
        
        // 建立複雜的公司資料結構
        let skills = [
            Skill(name: "Swift", level: 5, certified: true),
            Skill(name: "iOS 開發", level: 4, certified: false)
        ]
        
        let emergencyContact = EmergencyContact(
            name: "王小美",
            relationship: "配偶",
            phone: "0987-654-321"
        )
        
        let address = Address(
            street: "信義路五段 7 號",
            city: "台北市",
            zipCode: "11049",
            country: "台灣"
        )
        
        let personalInfo = PersonalInfo(
            address: address,
            emergencyContact: emergencyContact,
            skills: skills
        )
        
        let manager = Employee(
            id: 1,
            name: "陳經理",
            position: "部門經理",
            salary: 80000.0,
            personalInfo: personalInfo
        )
        
        let employees = [
            Employee(
                id: 2,
                name: "林工程師",
                position: "資深工程師",
                salary: 65000.0,
                personalInfo: personalInfo
            ),
            manager
        ]
        
        let department = Department(
            id: 1,
            name: "技術部",
            employees: employees,
            manager: manager
        )
        
        let company = Company(
            id: 1,
            name: "科技創新公司",
            departments: [department],
            headquarters: address
        )
        
        // 編碼複雜結構
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let jsonData = try encoder.encode(company)
            
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print("✅ 複雜結構編碼成功！")
                appendOutput("✅ 複雜巢狀結構 JSON：")
                appendOutput(jsonString)
                
                // 測試解析
                let decoder = JSONDecoder()
                let decodedCompany = try decoder.decode(Company.self, from: jsonData)
                
                appendOutput("\n✅ 解析驗證成功：")
                appendOutput("   公司: \(decodedCompany.name)")
                appendOutput("   部門數: \(decodedCompany.departments.count)")
                appendOutput("   員工總數: \(decodedCompany.departments.first?.employees.count ?? 0)")
                appendOutput("   經理: \(decodedCompany.departments.first?.manager?.name ?? "無")")
                
                appendOutput("\n💡 複雜結構處理要點：")
                appendOutput("   1. 保持結構層次清晰")
                appendOutput("   2. 適當使用可選型別避免強制解包")
                appendOutput("   3. 考慮循環引用問題")
                appendOutput("   4. 大型結構可能影響效能")
            }
        } catch {
            print("❌ 複雜結構處理失敗：\(error)")
            appendOutput("❌ 複雜結構處理失敗：\(error.localizedDescription)")
        }
        
        appendOutput("✨ 複雜巢狀結構示範完成！\n")
    }
    
    // MARK: - 4. 常見錯誤處理示範
    func demonstrateErrorHandling() {
        print("🎯 開始常見錯誤處理示範...")
        appendOutput("📚 常見錯誤處理示範")
        appendOutput("=" * 30)
        
        // 錯誤 1：格式錯誤的 JSON
        appendOutput("❌ 錯誤 1：格式錯誤的 JSON")
        let malformedJSON = """
        {
            "id": 1,
            "name": "測試用戶",
            "email": "test@example.com"
            // 缺少結尾括號
        """
        
        appendOutput("問題 JSON（格式錯誤）：")
        appendOutput(malformedJSON)
        
        if let data = malformedJSON.data(using: .utf8) {
            do {
                _ = try JSONSerialization.jsonObject(with: data)
            } catch {
                print("❌ 預期的格式錯誤：\(error)")
                appendOutput("❌ 捕獲格式錯誤：\(error.localizedDescription)")
            }
        }
        
        // 錯誤 2：缺少必要欄位
        appendOutput("\n❌ 錯誤 2：缺少必要欄位")
        let missingFieldJSON = """
        {
            "name": "測試用戶",
            "email": "test@example.com"
        }
        """
        
        appendOutput("問題 JSON（缺少 id 欄位）：")
        appendOutput(missingFieldJSON)
        
        if let data = missingFieldJSON.data(using: .utf8) {
            do {
                _ = try JSONDecoder().decode(User.self, from: data)
            } catch {
                print("❌ 預期的缺少欄位錯誤：\(error)")
                appendOutput("❌ 捕獲缺少欄位錯誤：\(error.localizedDescription)")
                
                if let decodingError = error as? DecodingError {
                    switch decodingError {
                    case .keyNotFound(let key, let context):
                        appendOutput("   缺少鍵值：\(key.stringValue)")
                        appendOutput("   錯誤路徑：\(context.codingPath)")
                    default:
                        break
                    }
                }
            }
        }
        
        // 錯誤 3：型別不符
        appendOutput("\n❌ 錯誤 3：型別不符")
        let typeMismatchJSON = """
        {
            "id": "不是數字",
            "name": "測試用戶",
            "email": "test@example.com"
        }
        """
        
        appendOutput("問題 JSON（id 應為數字）：")
        appendOutput(typeMismatchJSON)
        
        if let data = typeMismatchJSON.data(using: .utf8) {
            do {
                _ = try JSONDecoder().decode(User.self, from: data)
            } catch {
                print("❌ 預期的型別不符錯誤：\(error)")
                appendOutput("❌ 捕獲型別不符錯誤：\(error.localizedDescription)")
                
                if let decodingError = error as? DecodingError {
                    switch decodingError {
                    case .typeMismatch(let type, let context):
                        appendOutput("   預期型別：\(type)")
                        appendOutput("   錯誤位置：\(context.codingPath)")
                    default:
                        break
                    }
                }
            }
        }
        
        // 正確的錯誤處理方式
        appendOutput("\n✅ 正確的錯誤處理方式：")
        let validJSON = """
        {
            "id": 123,
            "name": "正確用戶",
            "email": "correct@example.com"
        }
        """
        
        if let data = validJSON.data(using: .utf8) {
            do {
                let user = try JSONDecoder().decode(User.self, from: data)
                appendOutput("✅ 成功解析：用戶 \(user.name)")
            } catch {
                appendOutput("❌ 解析失敗：\(error.localizedDescription)")
            }
        }
        
        appendOutput("\n💡 錯誤處理最佳實踐：")
        appendOutput("   1. 總是使用 do-catch 包裝解析程式碼")
        appendOutput("   2. 檢查 DecodingError 型別獲取詳細資訊")
        appendOutput("   3. 為關鍵欄位提供預設值或可選型別")
        appendOutput("   4. 記錄詳細錯誤資訊以便除錯")
        appendOutput("   5. 考慮使用自定義解碼邏輯處理特殊情況")
        
        appendOutput("✨ 常見錯誤處理示範完成！\n")
    }
    
    // MARK: - 5. 深層巢狀範例示範
    func demonstrateDeepNesting() {
        print("🎯 開始深層巢狀範例示範...")
        appendOutput("📚 深層巢狀範例示範")
        appendOutput("=" * 30)
        
        // 建立深層巢狀的組織結構
        let detailedAddress = DetailedAddress(
            street: "復興南路一段",
            buildingNumber: "390號",
            floor: 12,
            room: "1205",
            zipCode: "10665"
        )
        
        let contactInfo = ContactInfo(
            email: "employee@company.com",
            phone: "02-2345-6789",
            address: detailedAddress
        )
        
        let person = Person(
            id: 1,
            firstName: "志明",
            lastName: "陳",
            age: 30,
            contact: contactInfo
        )
        
        let room = Room(
            id: 1205,
            number: "1205",
            type: "辦公室",
            occupants: [person]
        )
        
        let floor = Floor(
            number: 12,
            type: "辦公樓層",
            rooms: [room]
        )
        
        let building = Building(
            id: 1,
            name: "科技大樓",
            address: "復興南路一段390號",
            floors: [floor]
        )
        
        let district = District(
            id: 1,
            name: "大安區",
            type: "商業區",
            buildings: [building]
        )
        
        let city = City(
            id: 1,
            name: "台北市",
            population: 2700000,
            districts: [district]
        )
        
        let country = Country(
            id: 1,
            name: "台灣",
            code: "TW",
            cities: [city]
        )
        
        let manager = Manager(
            id: 1,
            name: "王部長",
            department: "營運部",
            experience: 15
        )
        
        let region = Region(
            id: 1,
            name: "亞太區",
            countries: [country],
            regionalManager: manager
        )
        
        let metadata = OrganizationMetadata(
            founded: "2010",
            employees: 500,
            revenue: 1000000000.0,
            tags: ["科技", "創新", "軟體開發"]
        )
        
        let organization = Organization(
            id: 1,
            name: "全球科技公司",
            type: "跨國企業",
            regions: [region],
            metadata: metadata
        )
        
        // 編碼深層結構
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted]
            let jsonData = try encoder.encode(organization)
            
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print("✅ 深層結構編碼成功！")
                appendOutput("✅ 深層巢狀結構 JSON（前 500 字元）：")
                let preview = String(jsonString.prefix(500))
                appendOutput(preview)
                appendOutput("...\n（JSON 過長，僅顯示前 500 字元）")
                
                // 測試解析
                let decoder = JSONDecoder()
                let decodedOrg = try decoder.decode(Organization.self, from: jsonData)
                
                appendOutput("\n✅ 深層結構解析成功：")
                appendOutput("   組織: \(decodedOrg.name)")
                appendOutput("   類型: \(decodedOrg.type)")
                appendOutput("   區域數: \(decodedOrg.regions.count)")
                
                if let firstRegion = decodedOrg.regions.first {
                    appendOutput("   區域名稱: \(firstRegion.name)")
                    appendOutput("   國家數: \(firstRegion.countries.count)")
                    
                    if let firstCountry = firstRegion.countries.first {
                        appendOutput("   國家: \(firstCountry.name)")
                        appendOutput("   城市數: \(firstCountry.cities.count)")
                        
                        if let firstCity = firstCountry.cities.first {
                            appendOutput("   城市: \(firstCity.name)")
                            appendOutput("   人口: \(firstCity.population)")
                            appendOutput("   區域數: \(firstCity.districts.count)")
                            
                            if let firstDistrict = firstCity.districts.first,
                               let firstBuilding = firstDistrict.buildings.first,
                               let firstFloor = firstBuilding.floors.first,
                               let firstRoom = firstFloor.rooms.first,
                               let firstPerson = firstRoom.occupants.first {
                                appendOutput("   最深層人員: \(firstPerson.lastName)\(firstPerson.firstName)")
                                appendOutput("   樓層: \(firstFloor.number)F, 房間: \(firstRoom.number)")
                            }
                        }
                    }
                }
                
                appendOutput("\n📊 結構層次分析：")
                appendOutput("   層次 1: 組織 (Organization)")
                appendOutput("   層次 2: 區域 (Region)")
                appendOutput("   層次 3: 國家 (Country)")
                appendOutput("   層次 4: 城市 (City)")
                appendOutput("   層次 5: 區域 (District)")
                appendOutput("   層次 6: 建築物 (Building)")
                appendOutput("   層次 7: 樓層 (Floor)")
                appendOutput("   層次 8: 房間 (Room)")
                appendOutput("   層次 9: 人員 (Person)")
                appendOutput("   層次 10: 聯絡資訊 (ContactInfo)")
                appendOutput("   層次 11: 詳細地址 (DetailedAddress)")
                
                appendOutput("\n💡 深層巢狀處理要點：")
                appendOutput("   1. 注意記憶體使用量")
                appendOutput("   2. 考慮解析效能影響")
                appendOutput("   3. 避免無限深度遞迴")
                appendOutput("   4. 使用懶載入減少初始載入時間")
                appendOutput("   5. 考慮分頁或分段載入大型結構")
            }
        } catch {
            print("❌ 深層結構處理失敗：\(error)")
            appendOutput("❌ 深層結構處理失敗：\(error.localizedDescription)")
        }
        
        appendOutput("✨ 深層巢狀範例示範完成！\n")
    }
    
    // MARK: - 6. 型別轉換問題示範
    func demonstrateTypeConversion() {
        print("🎯 開始型別轉換問題示範...")
        appendOutput("📚 型別轉換問題示範")
        appendOutput("=" * 30)
        
        // 問題 1：字串數字混合
        appendOutput("❌ 問題 1：字串數字混合")
        let stringNumberJSON = """
        {
            "id": "123",
            "name": "混合型別用戶",
            "profile": {
                "age": "25",
                "preferences": {
                    "notifications": "true"
                }
            }
        }
        """
        
        appendOutput("問題 JSON（數字以字串形式）：")
        appendOutput(stringNumberJSON)
        
        appendOutput("🛠️ 使用容錯解碼方法...")
        
        if let data = stringNumberJSON.data(using: .utf8) {
            do {
                let user = try JSONDecoder().decode(FlexibleUser.self, from: data)
                print("✅ 容錯解碼成功！")
                appendOutput("✅ 使用容錯解碼成功：")
                appendOutput("   - ID: \(user.id) (從字串轉換)")
                appendOutput("   - 姓名: \(user.name)")
                appendOutput("   - 年齡: \(user.profile?.age ?? 0) (從字串轉換)")
                appendOutput("   - 通知: \(user.profile?.preferences.notifications ?? false) (從字串轉換)")
                
            } catch {
                print("❌ 容錯解碼失敗：\(error)")
                appendOutput("❌ 容錯解碼失敗：\(error.localizedDescription)")
            }
        }
        
        // 問題 2：null 值處理
        appendOutput("\n📚 問題 2：null 值處理")
        let nullValueJSON = """
        {
            "id": 456,
            "name": null,
            "email": "test@example.com",
            "profile": null,
            "contacts": null
        }
        """
        
        appendOutput("❌ 問題 JSON（包含 null 值）：")
        appendOutput(nullValueJSON)
        
        if let data = nullValueJSON.data(using: .utf8) {
            do {
                let user = try JSONDecoder().decode(NullSafeUser.self, from: data)
                print("✅ null 值處理成功！")
                appendOutput("✅ null 值處理成功：")
                appendOutput("   - ID: \(user.id)")
                appendOutput("   - 姓名: \(user.name ?? "無")")
                appendOutput("   - Email: \(user.email ?? "無")")
                appendOutput("   - 個人資料: \(user.profile == nil ? "無" : "有")")
                appendOutput("   - 聯絡方式: \(user.contacts?.count ?? 0) 筆")
                
            } catch {
                print("❌ null 值處理失敗：\(error)")
                appendOutput("❌ null 值處理失敗：\(error.localizedDescription)")
            }
        }
        
        appendOutput("\n💡 型別轉換最佳實踐：")
        appendOutput("   1. 使用可選型別處理可能缺失的值")
        appendOutput("   2. 實作自定義解碼處理型別不符")
        appendOutput("   3. 加入型別驗證和轉換邏輯")
        appendOutput("   4. 提供預設值作為備案")
        appendOutput("   5. 詳細記錄轉換錯誤原因")
        
        appendOutput("✨ 型別轉換問題示範完成！\n")
    }
}

// MARK: - 輔助擴展
extension String {
    static func * (left: String, right: Int) -> String {
        return String(repeating: left, count: right)
    }
}
