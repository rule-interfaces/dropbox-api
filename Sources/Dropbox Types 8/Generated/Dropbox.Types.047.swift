public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamFolderArchiveLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.TeamTeamFolderArchiveLaunchAsyncJobId)
        indirect case complete(Dropbox.TeamTeamFolderArchiveLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamFolderArchiveLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.TeamTeamFolderArchiveLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.TeamTeamFolderArchiveLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.TeamTeamFolderArchiveLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.TeamTeamFolderArchiveLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
