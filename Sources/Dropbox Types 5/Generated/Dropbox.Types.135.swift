public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum MembersPageMembersSuspendBatchTaskFailure: Hashable, Sendable, JSON.Coded {
        indirect case unusableResult(Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult)
        case other(JSON)
    }
}

extension Dropbox.MembersPageMembersSuspendBatchTaskFailure {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("unusable_result") { return .unusableResult(try Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unusableResult(let value): try Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
