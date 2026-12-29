public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharingLinkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case defaultNoOne(Dropbox.TeamLogSharingLinkPolicyDefaultNoOne)
        indirect case defaultPrivate(Dropbox.TeamLogSharingLinkPolicyDefaultPrivate)
        indirect case defaultPublic(Dropbox.TeamLogSharingLinkPolicyDefaultPublic)
        indirect case onlyPrivate(Dropbox.TeamLogSharingLinkPolicyOnlyPrivate)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharingLinkPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default_no_one") { return .defaultNoOne(try Dropbox.TeamLogSharingLinkPolicyDefaultNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default_private") { return .defaultPrivate(try Dropbox.TeamLogSharingLinkPolicyDefaultPrivate.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default_public") { return .defaultPublic(try Dropbox.TeamLogSharingLinkPolicyDefaultPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("only_private") { return .onlyPrivate(try Dropbox.TeamLogSharingLinkPolicyOnlyPrivate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultNoOne(let value): try Dropbox.TeamLogSharingLinkPolicyDefaultNoOne.coder.json(value)
                case .defaultPrivate(let value): try Dropbox.TeamLogSharingLinkPolicyDefaultPrivate.coder.json(value)
                case .defaultPublic(let value): try Dropbox.TeamLogSharingLinkPolicyDefaultPublic.coder.json(value)
                case .onlyPrivate(let value): try Dropbox.TeamLogSharingLinkPolicyOnlyPrivate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
