public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderAccessError: Hashable, Sendable, JSON.Coded {
        indirect case invalidTeamFolderId(Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId)
        indirect case noAccess(Dropbox.TeamTeamFolderAccessErrorNoAccess)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderAccessError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("invalid_team_folder_id") { return .invalidTeamFolderId(try Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_access") { return .noAccess(try Dropbox.TeamTeamFolderAccessErrorNoAccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invalidTeamFolderId(let value): try Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId.coder.json(value)
                case .noAccess(let value): try Dropbox.TeamTeamFolderAccessErrorNoAccess.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
