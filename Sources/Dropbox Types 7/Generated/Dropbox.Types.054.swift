public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderStatus: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamTeamFolderStatusActive)
        indirect case archived(Dropbox.TeamTeamFolderStatusArchived)
        indirect case archiveInProgress(Dropbox.TeamTeamFolderStatusArchiveInProgress)
        indirect case inactive(Dropbox.TeamTeamFolderStatusInactive)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamTeamFolderStatusActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("archived") { return .archived(try Dropbox.TeamTeamFolderStatusArchived.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("archive_in_progress") { return .archiveInProgress(try Dropbox.TeamTeamFolderStatusArchiveInProgress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inactive") { return .inactive(try Dropbox.TeamTeamFolderStatusInactive.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamTeamFolderStatusActive.coder.json(value)
                case .archived(let value): try Dropbox.TeamTeamFolderStatusArchived.coder.json(value)
                case .archiveInProgress(let value): try Dropbox.TeamTeamFolderStatusArchiveInProgress.coder.json(value)
                case .inactive(let value): try Dropbox.TeamTeamFolderStatusInactive.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
