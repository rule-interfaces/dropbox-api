public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamTeamFolderArchiveError: Hashable, Sendable, JSON.Coded {
        indirect case accessError(Dropbox.TeamTeamFolderArchiveErrorAccessError)
        indirect case statusError(Dropbox.TeamTeamFolderArchiveErrorStatusError)
        indirect case teamSharedDropboxError(Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderArchiveError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.TeamTeamFolderArchiveErrorAccessError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("status_error") { return .statusError(try Dropbox.TeamTeamFolderArchiveErrorStatusError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_shared_dropbox_error") {
                    return .teamSharedDropboxError(try Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessError(let value): try Dropbox.TeamTeamFolderArchiveErrorAccessError.coder.json(value)
                case .statusError(let value): try Dropbox.TeamTeamFolderArchiveErrorStatusError.coder.json(value)
                case .teamSharedDropboxError(let value): try Dropbox.TeamTeamFolderArchiveErrorTeamSharedDropboxError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
