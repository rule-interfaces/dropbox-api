public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperFolderSharingPolicyType: Hashable, Sendable, JSON.Coded {
        indirect case team(Dropbox.PaperFolderSharingPolicyTypeTeam)
        indirect case inviteOnly(Dropbox.PaperFolderSharingPolicyTypeInviteOnly)
        case other(JSON)
    }
}

extension Dropbox.PaperFolderSharingPolicyType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.PaperFolderSharingPolicyTypeTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invite_only") { return .inviteOnly(try Dropbox.PaperFolderSharingPolicyTypeInviteOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try Dropbox.PaperFolderSharingPolicyTypeTeam.coder.json(value)
                case .inviteOnly(let value): try Dropbox.PaperFolderSharingPolicyTypeInviteOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
