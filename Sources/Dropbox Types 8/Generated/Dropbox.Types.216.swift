public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingUnshareFolderError: Hashable, Sendable, JSON.Coded {
        indirect case accessError(Dropbox.SharingUnshareFolderErrorAccessError)
        indirect case teamFolder(Dropbox.SharingUnshareFolderErrorTeamFolder)
        indirect case noPermission(Dropbox.SharingUnshareFolderErrorNoPermission)
        indirect case tooManyFiles(Dropbox.SharingUnshareFolderErrorTooManyFiles)
        indirect case folderIsInsideSharedFolder(Dropbox.SharingUnshareFolderErrorFolderIsInsideSharedFolder)
        indirect case folderContainsSharedFolder(Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder)
        case other(JSON)
    }
}

extension Dropbox.SharingUnshareFolderError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.SharingUnshareFolderErrorAccessError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder") { return .teamFolder(try Dropbox.SharingUnshareFolderErrorTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_permission") { return .noPermission(try Dropbox.SharingUnshareFolderErrorNoPermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.SharingUnshareFolderErrorTooManyFiles.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder_is_inside_shared_folder") {
                    return .folderIsInsideSharedFolder(try Dropbox.SharingUnshareFolderErrorFolderIsInsideSharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folder_contains_shared_folder") {
                    return .folderContainsSharedFolder(try Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessError(let value): try Dropbox.SharingUnshareFolderErrorAccessError.coder.json(value)
                case .teamFolder(let value): try Dropbox.SharingUnshareFolderErrorTeamFolder.coder.json(value)
                case .noPermission(let value): try Dropbox.SharingUnshareFolderErrorNoPermission.coder.json(value)
                case .tooManyFiles(let value): try Dropbox.SharingUnshareFolderErrorTooManyFiles.coder.json(value)
                case .folderIsInsideSharedFolder(let value): try Dropbox.SharingUnshareFolderErrorFolderIsInsideSharedFolder.coder.json(value)
                case .folderContainsSharedFolder(let value): try Dropbox.SharingUnshareFolderErrorFolderContainsSharedFolder.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
