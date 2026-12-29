public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingPermissionDeniedReason: Hashable, Sendable, JSON.Coded {
        indirect case userNotSameTeamAsOwner(Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner)
        indirect case userNotAllowedByOwner(Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner)
        indirect case targetIsIndirectMember(Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember)
        indirect case targetIsOwner(Dropbox.SharingPermissionDeniedReasonTargetIsOwner)
        indirect case targetIsSelf(Dropbox.SharingPermissionDeniedReasonTargetIsSelf)
        indirect case targetNotActive(Dropbox.SharingPermissionDeniedReasonTargetNotActive)
        indirect case folderIsLimitedTeamFolder(Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder)
        indirect case ownerNotOnTeam(Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam)
        indirect case permissionDenied(Dropbox.SharingPermissionDeniedReasonPermissionDenied)
        indirect case restrictedByTeam(Dropbox.SharingPermissionDeniedReasonRestrictedByTeam)
        indirect case userAccountType(Dropbox.SharingPermissionDeniedReasonUserAccountType)
        indirect case userNotOnTeam(Dropbox.SharingPermissionDeniedReasonUserNotOnTeam)
        indirect case folderIsInsideSharedFolder(Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder)
        indirect case restrictedByParentFolder(Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder)
        indirect case insufficientPlan(Dropbox.SharingPermissionDeniedReasonInsufficientPlan)
        indirect case folderContainsSharedFolder(Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder)
        case other(JSON)
    }
}

extension Dropbox.SharingPermissionDeniedReason {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("insufficient_plan") { return .insufficientPlan(try Dropbox.SharingPermissionDeniedReasonInsufficientPlan.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_not_same_team_as_owner") {
                    return .userNotSameTeamAsOwner(try Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("user_not_allowed_by_owner") {
                    return .userNotAllowedByOwner(try Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("target_is_indirect_member") {
                    return .targetIsIndirectMember(try Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("target_is_owner") { return .targetIsOwner(try Dropbox.SharingPermissionDeniedReasonTargetIsOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("target_is_self") { return .targetIsSelf(try Dropbox.SharingPermissionDeniedReasonTargetIsSelf.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("target_not_active") { return .targetNotActive(try Dropbox.SharingPermissionDeniedReasonTargetNotActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_is_limited_team_folder") {
                    return .folderIsLimitedTeamFolder(try Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("owner_not_on_team") { return .ownerNotOnTeam(try Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("permission_denied") { return .permissionDenied(try Dropbox.SharingPermissionDeniedReasonPermissionDenied.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("restricted_by_team") { return .restrictedByTeam(try Dropbox.SharingPermissionDeniedReasonRestrictedByTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_account_type") { return .userAccountType(try Dropbox.SharingPermissionDeniedReasonUserAccountType.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_not_on_team") { return .userNotOnTeam(try Dropbox.SharingPermissionDeniedReasonUserNotOnTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_is_inside_shared_folder") {
                    return .folderIsInsideSharedFolder(try Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("restricted_by_parent_folder") {
                    return .restrictedByParentFolder(try Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_contains_shared_folder") {
                    return .folderContainsSharedFolder(try Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userNotSameTeamAsOwner(let value): try Dropbox.SharingPermissionDeniedReasonUserNotSameTeamAsOwner.coder.json(value)
                case .userNotAllowedByOwner(let value): try Dropbox.SharingPermissionDeniedReasonUserNotAllowedByOwner.coder.json(value)
                case .targetIsIndirectMember(let value): try Dropbox.SharingPermissionDeniedReasonTargetIsIndirectMember.coder.json(value)
                case .targetIsOwner(let value): try Dropbox.SharingPermissionDeniedReasonTargetIsOwner.coder.json(value)
                case .targetIsSelf(let value): try Dropbox.SharingPermissionDeniedReasonTargetIsSelf.coder.json(value)
                case .targetNotActive(let value): try Dropbox.SharingPermissionDeniedReasonTargetNotActive.coder.json(value)
                case .folderIsLimitedTeamFolder(let value): try Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder.coder.json(value)
                case .ownerNotOnTeam(let value): try Dropbox.SharingPermissionDeniedReasonOwnerNotOnTeam.coder.json(value)
                case .permissionDenied(let value): try Dropbox.SharingPermissionDeniedReasonPermissionDenied.coder.json(value)
                case .restrictedByTeam(let value): try Dropbox.SharingPermissionDeniedReasonRestrictedByTeam.coder.json(value)
                case .userAccountType(let value): try Dropbox.SharingPermissionDeniedReasonUserAccountType.coder.json(value)
                case .userNotOnTeam(let value): try Dropbox.SharingPermissionDeniedReasonUserNotOnTeam.coder.json(value)
                case .folderIsInsideSharedFolder(let value): try Dropbox.SharingPermissionDeniedReasonFolderIsInsideSharedFolder.coder.json(value)
                case .restrictedByParentFolder(let value): try Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder.coder.json(value)
                case .insufficientPlan(let value): try Dropbox.SharingPermissionDeniedReasonInsufficientPlan.coder.json(value)
                case .folderContainsSharedFolder(let value): try Dropbox.SharingPermissionDeniedReasonFolderContainsSharedFolder.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
