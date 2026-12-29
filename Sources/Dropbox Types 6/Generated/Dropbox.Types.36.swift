public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogIdentifierType: Hashable, Sendable, JSON.Coded {
        indirect case email(Dropbox.TeamLogIdentifierTypeEmail)
        indirect case facebookProfileName(Dropbox.TeamLogIdentifierTypeFacebookProfileName)
        case other(JSON)
    }
}

extension Dropbox.TeamLogIdentifierType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("email") { return .email(try Dropbox.TeamLogIdentifierTypeEmail.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("facebook_profile_name") { return .facebookProfileName(try Dropbox.TeamLogIdentifierTypeFacebookProfileName.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .email(let value): try Dropbox.TeamLogIdentifierTypeEmail.coder.json(value)
                case .facebookProfileName(let value): try Dropbox.TeamLogIdentifierTypeFacebookProfileName.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
