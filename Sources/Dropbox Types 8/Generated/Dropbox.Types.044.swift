public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum MembersPageMembersSuspendBatchJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress)
        indirect case complete(Dropbox.MembersPageMembersSuspendBatchJobStatusComplete)
        indirect case failed(Dropbox.MembersPageMembersSuspendBatchJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.MembersPageMembersSuspendBatchJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.MembersPageMembersSuspendBatchJobStatusFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.MembersPageMembersSuspendBatchJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.MembersPageMembersSuspendBatchJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
