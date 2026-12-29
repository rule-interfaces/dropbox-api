public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingLinkAudienceDisallowedReason: Hashable, Sendable, JSON.Coded {
        indirect case deleteAndRecreate(Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate)
        indirect case restrictedBySharedFolder(Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder)
        indirect case restrictedByTeam(Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam)
        indirect case userNotOnTeam(Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam)
        indirect case userAccountType(Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType)
        indirect case permissionDenied(Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkAudienceDisallowedReason {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("delete_and_recreate") {
                    return .deleteAndRecreate(try Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("restricted_by_shared_folder") {
                    return .restrictedBySharedFolder(try Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("restricted_by_team") { return .restrictedByTeam(try Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_not_on_team") { return .userNotOnTeam(try Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_account_type") { return .userAccountType(try Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("permission_denied") { return .permissionDenied(try Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deleteAndRecreate(let value): try Dropbox.SharingLinkAudienceDisallowedReasonDeleteAndRecreate.coder.json(value)
                case .restrictedBySharedFolder(let value): try Dropbox.SharingLinkAudienceDisallowedReasonRestrictedBySharedFolder.coder.json(value)
                case .restrictedByTeam(let value): try Dropbox.SharingLinkAudienceDisallowedReasonRestrictedByTeam.coder.json(value)
                case .userNotOnTeam(let value): try Dropbox.SharingLinkAudienceDisallowedReasonUserNotOnTeam.coder.json(value)
                case .userAccountType(let value): try Dropbox.SharingLinkAudienceDisallowedReasonUserAccountType.coder.json(value)
                case .permissionDenied(let value): try Dropbox.SharingLinkAudienceDisallowedReasonPermissionDenied.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
