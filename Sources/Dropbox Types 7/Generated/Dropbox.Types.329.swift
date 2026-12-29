public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderInvalidStatusError: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamTeamFolderInvalidStatusErrorActive)
        indirect case archived(Dropbox.TeamTeamFolderInvalidStatusErrorArchived)
        indirect case archiveInProgress(Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderInvalidStatusError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamTeamFolderInvalidStatusErrorActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("archived") { return .archived(try Dropbox.TeamTeamFolderInvalidStatusErrorArchived.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("archive_in_progress") { return .archiveInProgress(try Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamTeamFolderInvalidStatusErrorActive.coder.json(value)
                case .archived(let value): try Dropbox.TeamTeamFolderInvalidStatusErrorArchived.coder.json(value)
                case .archiveInProgress(let value): try Dropbox.TeamTeamFolderInvalidStatusErrorArchiveInProgress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
