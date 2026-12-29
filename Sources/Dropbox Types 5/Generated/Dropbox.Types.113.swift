public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum CommonRootInfo: Hashable, Sendable, JSON.Coded {
        indirect case team(Dropbox.CommonRootInfoTeam)
        indirect case user(Dropbox.CommonRootInfoUser)
        indirect case unlisted(Dropbox.CommonRootInfoUnlisted)
        case other(JSON)
    }
}

extension Dropbox.CommonRootInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.CommonRootInfoTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user") { return .user(try Dropbox.CommonRootInfoUser.coder.parse(json: json)) }
                if json.isObject && Dropbox.has(json, ["home_namespace_id", "root_namespace_id", ".tag"]) { return .unlisted(try Dropbox.CommonRootInfoUnlisted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try Dropbox.CommonRootInfoTeam.coder.json(value)
                case .user(let value): try Dropbox.CommonRootInfoUser.coder.json(value)
                case .unlisted(let value): try Dropbox.CommonRootInfoUnlisted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
