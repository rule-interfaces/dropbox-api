public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamGroupAccessType: Hashable, Sendable, JSON.Coded {
        indirect case member(Dropbox.TeamGroupAccessTypeMember)
        indirect case owner(Dropbox.TeamGroupAccessTypeOwner)
        case other(JSON)
    }
}

extension Dropbox.TeamGroupAccessType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("member") { return .member(try Dropbox.TeamGroupAccessTypeMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("owner") { return .owner(try Dropbox.TeamGroupAccessTypeOwner.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .member(let value): try Dropbox.TeamGroupAccessTypeMember.coder.json(value)
                case .owner(let value): try Dropbox.TeamGroupAccessTypeOwner.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
