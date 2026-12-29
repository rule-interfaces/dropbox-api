public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharedLinkPolicyRequest: Hashable, Sendable, JSON.Coded {
        indirect case anyone(Dropbox.SharingSharedLinkPolicyAnyone)
        indirect case team(Dropbox.SharingSharedLinkPolicyTeam)
        indirect case members(Dropbox.SharingSharedLinkPolicyMembers)
        case other(JSON)
    }
}

extension Dropbox.SharingSharedLinkPolicyRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.SharingSharedLinkPolicyAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.SharingSharedLinkPolicyTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("members") { return .members(try Dropbox.SharingSharedLinkPolicyMembers.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyone(let value): try Dropbox.SharingSharedLinkPolicyAnyone.coder.json(value)
                case .team(let value): try Dropbox.SharingSharedLinkPolicyTeam.coder.json(value)
                case .members(let value): try Dropbox.SharingSharedLinkPolicyMembers.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
