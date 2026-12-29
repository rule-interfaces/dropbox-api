public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamCommonGroupType: Hashable, Sendable, JSON.Coded {
        indirect case team(Dropbox.TeamCommonGroupTypeTeam)
        indirect case userManaged(Dropbox.TeamCommonGroupTypeUserManaged)
        case other(JSON)
    }
}

extension Dropbox.TeamCommonGroupType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.TeamCommonGroupTypeTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_managed") { return .userManaged(try Dropbox.TeamCommonGroupTypeUserManaged.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try Dropbox.TeamCommonGroupTypeTeam.coder.json(value)
                case .userManaged(let value): try Dropbox.TeamCommonGroupTypeUserManaged.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
