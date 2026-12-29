public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderArchiveJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.TeamTeamFolderArchiveJobStatusInProgress)
        indirect case complete(Dropbox.TeamTeamFolderArchiveJobStatusComplete)
        indirect case failed(Dropbox.TeamTeamFolderArchiveJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderArchiveJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.TeamTeamFolderArchiveJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.TeamTeamFolderArchiveJobStatusFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.TeamTeamFolderArchiveJobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.TeamTeamFolderArchiveJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.TeamTeamFolderArchiveJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.TeamTeamFolderArchiveJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
