public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamMembersAddJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.TeamMembersAddJobStatusInProgress)
        indirect case complete(Dropbox.TeamMembersAddJobStatusComplete)
        indirect case failed(Dropbox.TeamMembersAddJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.TeamMembersAddJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.TeamMembersAddJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.TeamMembersAddJobStatusInProgress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.TeamMembersAddJobStatusFailed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.TeamMembersAddJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.TeamMembersAddJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.TeamMembersAddJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
