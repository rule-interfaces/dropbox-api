public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamCommonGroupManagementTypeRequest: Hashable, Sendable, JSON.Coded {
        indirect case userManaged(Dropbox.TeamCommonGroupManagementTypeUserManaged)
        indirect case companyManaged(Dropbox.TeamCommonGroupManagementTypeCompanyManaged)
        indirect case systemManaged(Dropbox.TeamCommonGroupManagementTypeSystemManaged)
        case other(JSON)
    }
}

extension Dropbox.TeamCommonGroupManagementTypeRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("user_managed") { return .userManaged(try Dropbox.TeamCommonGroupManagementTypeUserManaged.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("company_managed") { return .companyManaged(try Dropbox.TeamCommonGroupManagementTypeCompanyManaged.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("system_managed") { return .systemManaged(try Dropbox.TeamCommonGroupManagementTypeSystemManaged.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userManaged(let value): try Dropbox.TeamCommonGroupManagementTypeUserManaged.coder.json(value)
                case .companyManaged(let value): try Dropbox.TeamCommonGroupManagementTypeCompanyManaged.coder.json(value)
                case .systemManaged(let value): try Dropbox.TeamCommonGroupManagementTypeSystemManaged.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
