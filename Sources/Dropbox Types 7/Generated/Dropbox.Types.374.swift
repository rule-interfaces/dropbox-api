public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogReplaySharingPolicy: Hashable, Sendable, JSON.Coded {
        indirect case anyone(Dropbox.TeamLogReplaySharingPolicyAnyone)
        indirect case teamAndAllowlist(Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist)
        indirect case teamOnly(Dropbox.TeamLogReplaySharingPolicyTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogReplaySharingPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.TeamLogReplaySharingPolicyAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_allowlist") { return .teamAndAllowlist(try Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogReplaySharingPolicyTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anyone(let value): try Dropbox.TeamLogReplaySharingPolicyAnyone.coder.json(value)
                case .teamAndAllowlist(let value): try Dropbox.TeamLogReplaySharingPolicyTeamAndAllowlist.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogReplaySharingPolicyTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
