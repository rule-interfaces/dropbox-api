public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMediaHubLinkSharingPolicy: Hashable, Sendable, JSON.Coded {
        indirect case noOne(Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne)
        indirect case `public`(Dropbox.TeamLogMediaHubLinkSharingPolicyPublic)
        indirect case teamOnly(Dropbox.TeamLogMediaHubLinkSharingPolicyTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMediaHubLinkSharingPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("no_one") { return .noOne(try Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.TeamLogMediaHubLinkSharingPolicyPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogMediaHubLinkSharingPolicyTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noOne(let value): try Dropbox.TeamLogMediaHubLinkSharingPolicyNoOne.coder.json(value)
                case .`public`(let value): try Dropbox.TeamLogMediaHubLinkSharingPolicyPublic.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogMediaHubLinkSharingPolicyTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
