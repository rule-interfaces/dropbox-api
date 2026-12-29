public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMemberRequestsPolicy: Hashable, Sendable, JSON.Coded {
        indirect case autoAccept(Dropbox.TeamLogMemberRequestsPolicyAutoAccept)
        indirect case disabled(Dropbox.TeamLogMemberRequestsPolicyDisabled)
        indirect case requireApproval(Dropbox.TeamLogMemberRequestsPolicyRequireApproval)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMemberRequestsPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("auto_accept") { return .autoAccept(try Dropbox.TeamLogMemberRequestsPolicyAutoAccept.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogMemberRequestsPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("require_approval") { return .requireApproval(try Dropbox.TeamLogMemberRequestsPolicyRequireApproval.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoAccept(let value): try Dropbox.TeamLogMemberRequestsPolicyAutoAccept.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogMemberRequestsPolicyDisabled.coder.json(value)
                case .requireApproval(let value): try Dropbox.TeamLogMemberRequestsPolicyRequireApproval.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
