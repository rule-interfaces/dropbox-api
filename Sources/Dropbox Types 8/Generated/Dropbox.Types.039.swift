public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMembersAddLaunchV2Result: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.TeamMembersAddLaunchV2ResultAsyncJobId)
        indirect case complete(Dropbox.TeamMembersAddLaunchV2ResultComplete)
        case other(JSON)
    }
}

extension Dropbox.TeamMembersAddLaunchV2Result {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.TeamMembersAddLaunchV2ResultComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.TeamMembersAddLaunchV2ResultAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.TeamMembersAddLaunchV2ResultAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.TeamMembersAddLaunchV2ResultComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
