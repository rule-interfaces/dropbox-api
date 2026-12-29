public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMembersAddLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.TeamMembersAddLaunchAsyncJobId)
        indirect case complete(Dropbox.TeamMembersAddLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.TeamMembersAddLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.TeamMembersAddLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.TeamMembersAddLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.TeamMembersAddLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.TeamMembersAddLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
