public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingShareFolderError: Hashable, Sendable, JSON.Coded {
        indirect case emailUnverified(Dropbox.SharingShareFolderErrorEmailUnverified)
        indirect case badPath(Dropbox.SharingShareFolderErrorBadPath)
        indirect case teamPolicyDisallowsMemberPolicy(Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy)
        indirect case disallowedSharedLinkPolicy(Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy)
        indirect case tooManyMounts(Dropbox.SharingShareFolderErrorTooManyMounts)
        indirect case noPermission(Dropbox.SharingShareFolderErrorNoPermission)
        case other(JSON)
    }
}

extension Dropbox.SharingShareFolderError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("bad_path") { return .badPath(try Dropbox.SharingShareFolderErrorBadPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_mounts") { return .tooManyMounts(try Dropbox.SharingShareFolderErrorTooManyMounts.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email_unverified") { return .emailUnverified(try Dropbox.SharingShareFolderErrorEmailUnverified.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_policy_disallows_member_policy") {
                    return .teamPolicyDisallowsMemberPolicy(try Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("disallowed_shared_link_policy") {
                    return .disallowedSharedLinkPolicy(try Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("no_permission") { return .noPermission(try Dropbox.SharingShareFolderErrorNoPermission.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .emailUnverified(let value): try Dropbox.SharingShareFolderErrorEmailUnverified.coder.json(value)
                case .badPath(let value): try Dropbox.SharingShareFolderErrorBadPath.coder.json(value)
                case .teamPolicyDisallowsMemberPolicy(let value): try Dropbox.SharingShareFolderErrorTeamPolicyDisallowsMemberPolicy.coder.json(value)
                case .disallowedSharedLinkPolicy(let value): try Dropbox.SharingShareFolderErrorDisallowedSharedLinkPolicy.coder.json(value)
                case .tooManyMounts(let value): try Dropbox.SharingShareFolderErrorTooManyMounts.coder.json(value)
                case .noPermission(let value): try Dropbox.SharingShareFolderErrorNoPermission.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
