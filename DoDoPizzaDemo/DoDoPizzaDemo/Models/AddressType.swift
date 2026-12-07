enum AddressType: String, Codable {
    case home = "house"
    case work = "briefcase"
    case other = "mappin"
    
    var title: String {
        switch self {
        case .home:
            return "Дом"
        case .work:
            return "работа"
        case .other:
            return "Другое"
        }
    }
}

