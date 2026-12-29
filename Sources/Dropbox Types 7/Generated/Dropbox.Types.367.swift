public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPaperDefaultFolderPolicy: Hashable, Sendable, JSON.Coded {
        indirect case everyoneInTeam(Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam)
        indirect case inviteOnly(Dropbox.TeamLogPaperDefaultFolderPolicyInviteOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPaperDefaultFolderPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("everyone_in_team") { return .everyoneInTeam(try Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_only") { return .inviteOnly(try Dropbox.TeamLogPaperDefaultFolderPolicyInviteOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .everyoneInTeam(let value): try Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam.coder.json(value)
                case .inviteOnly(let value): try Dropbox.TeamLogPaperDefaultFolderPolicyInviteOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
