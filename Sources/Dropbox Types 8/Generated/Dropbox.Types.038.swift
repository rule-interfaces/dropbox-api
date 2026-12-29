public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMembersAddJobStatusV2Result: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.TeamMembersAddJobStatusV2ResultInProgress)
        indirect case complete(Dropbox.TeamMembersAddJobStatusV2ResultComplete)
        indirect case failed(Dropbox.TeamMembersAddJobStatusV2ResultFailed)
        case other(JSON)
    }
}

extension Dropbox.TeamMembersAddJobStatusV2Result {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.TeamMembersAddJobStatusV2ResultComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.TeamMembersAddJobStatusV2ResultInProgress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.TeamMembersAddJobStatusV2ResultFailed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.TeamMembersAddJobStatusV2ResultInProgress.coder.json(value)
                case .complete(let value): try Dropbox.TeamMembersAddJobStatusV2ResultComplete.coder.json(value)
                case .failed(let value): try Dropbox.TeamMembersAddJobStatusV2ResultFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
