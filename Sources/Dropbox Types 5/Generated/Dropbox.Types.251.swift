public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingVisibilityPolicyDisallowedReason: Hashable, Sendable, JSON.Coded {
        indirect case deleteAndRecreate(Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate)
        indirect case restrictedBySharedFolder(Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder)
        indirect case restrictedByTeam(Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedByTeam)
        indirect case userNotOnTeam(Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam)
        indirect case userAccountType(Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType)
        indirect case permissionDenied(Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied)
        case other(JSON)
    }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReason {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("delete_and_recreate") {
                    return .deleteAndRecreate(try Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("restricted_by_shared_folder") {
                    return .restrictedBySharedFolder(try Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("restricted_by_team") {
                    return .restrictedByTeam(try Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedByTeam.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("user_not_on_team") { return .userNotOnTeam(try Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_account_type") {
                    return .userAccountType(try Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("permission_denied") {
                    return .permissionDenied(try Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deleteAndRecreate(let value): try Dropbox.SharingVisibilityPolicyDisallowedReasonDeleteAndRecreate.coder.json(value)
                case .restrictedBySharedFolder(let value): try Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedBySharedFolder.coder.json(value)
                case .restrictedByTeam(let value): try Dropbox.SharingVisibilityPolicyDisallowedReasonRestrictedByTeam.coder.json(value)
                case .userNotOnTeam(let value): try Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam.coder.json(value)
                case .userAccountType(let value): try Dropbox.SharingVisibilityPolicyDisallowedReasonUserAccountType.coder.json(value)
                case .permissionDenied(let value): try Dropbox.SharingVisibilityPolicyDisallowedReasonPermissionDenied.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
