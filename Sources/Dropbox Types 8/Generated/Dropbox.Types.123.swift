public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingRemoveFolderMemberError: Hashable, Sendable, JSON.Coded {
        indirect case accessError(Dropbox.SharingRemoveFolderMemberErrorAccessError)
        indirect case memberError(Dropbox.SharingRemoveFolderMemberErrorMemberError)
        indirect case folderOwner(Dropbox.SharingRemoveFolderMemberErrorFolderOwner)
        indirect case groupAccess(Dropbox.SharingRemoveFolderMemberErrorGroupAccess)
        indirect case teamFolder(Dropbox.SharingRemoveFolderMemberErrorTeamFolder)
        indirect case noPermission(Dropbox.SharingRemoveFolderMemberErrorNoPermission)
        indirect case tooManyFiles(Dropbox.SharingRemoveFolderMemberErrorTooManyFiles)
        case other(JSON)
    }
}

extension Dropbox.SharingRemoveFolderMemberError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.SharingRemoveFolderMemberErrorAccessError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_error") { return .memberError(try Dropbox.SharingRemoveFolderMemberErrorMemberError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_owner") { return .folderOwner(try Dropbox.SharingRemoveFolderMemberErrorFolderOwner.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("group_access") { return .groupAccess(try Dropbox.SharingRemoveFolderMemberErrorGroupAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder") { return .teamFolder(try Dropbox.SharingRemoveFolderMemberErrorTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_permission") { return .noPermission(try Dropbox.SharingRemoveFolderMemberErrorNoPermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.SharingRemoveFolderMemberErrorTooManyFiles.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessError(let value): try Dropbox.SharingRemoveFolderMemberErrorAccessError.coder.json(value)
                case .memberError(let value): try Dropbox.SharingRemoveFolderMemberErrorMemberError.coder.json(value)
                case .folderOwner(let value): try Dropbox.SharingRemoveFolderMemberErrorFolderOwner.coder.json(value)
                case .groupAccess(let value): try Dropbox.SharingRemoveFolderMemberErrorGroupAccess.coder.json(value)
                case .teamFolder(let value): try Dropbox.SharingRemoveFolderMemberErrorTeamFolder.coder.json(value)
                case .noPermission(let value): try Dropbox.SharingRemoveFolderMemberErrorNoPermission.coder.json(value)
                case .tooManyFiles(let value): try Dropbox.SharingRemoveFolderMemberErrorTooManyFiles.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
