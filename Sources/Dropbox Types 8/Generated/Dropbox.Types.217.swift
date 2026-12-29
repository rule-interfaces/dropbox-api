public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingRelinquishFolderMembershipError: Hashable, Sendable, JSON.Coded {
        indirect case accessError(Dropbox.SharingRelinquishFolderMembershipErrorAccessError)
        indirect case folderOwner(Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner)
        indirect case mounted(Dropbox.SharingRelinquishFolderMembershipErrorMounted)
        indirect case groupAccess(Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess)
        indirect case teamFolder(Dropbox.SharingRelinquishFolderMembershipErrorTeamFolder)
        indirect case noPermission(Dropbox.SharingRelinquishFolderMembershipErrorNoPermission)
        indirect case noExplicitAccess(Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess)
        case other(JSON)
    }
}

extension Dropbox.SharingRelinquishFolderMembershipError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.SharingRelinquishFolderMembershipErrorAccessError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_owner") { return .folderOwner(try Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mounted") { return .mounted(try Dropbox.SharingRelinquishFolderMembershipErrorMounted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_access") { return .groupAccess(try Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder") { return .teamFolder(try Dropbox.SharingRelinquishFolderMembershipErrorTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_permission") { return .noPermission(try Dropbox.SharingRelinquishFolderMembershipErrorNoPermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_explicit_access") {
                    return .noExplicitAccess(try Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessError(let value): try Dropbox.SharingRelinquishFolderMembershipErrorAccessError.coder.json(value)
                case .folderOwner(let value): try Dropbox.SharingRelinquishFolderMembershipErrorFolderOwner.coder.json(value)
                case .mounted(let value): try Dropbox.SharingRelinquishFolderMembershipErrorMounted.coder.json(value)
                case .groupAccess(let value): try Dropbox.SharingRelinquishFolderMembershipErrorGroupAccess.coder.json(value)
                case .teamFolder(let value): try Dropbox.SharingRelinquishFolderMembershipErrorTeamFolder.coder.json(value)
                case .noPermission(let value): try Dropbox.SharingRelinquishFolderMembershipErrorNoPermission.coder.json(value)
                case .noExplicitAccess(let value): try Dropbox.SharingRelinquishFolderMembershipErrorNoExplicitAccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
