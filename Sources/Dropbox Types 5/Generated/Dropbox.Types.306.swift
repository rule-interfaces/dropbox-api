public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDeviceApprovalsPolicy: Hashable, Sendable, JSON.Coded {
        indirect case limited(Dropbox.TeamLogDeviceApprovalsPolicyLimited)
        indirect case unlimited(Dropbox.TeamLogDeviceApprovalsPolicyUnlimited)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDeviceApprovalsPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("limited") { return .limited(try Dropbox.TeamLogDeviceApprovalsPolicyLimited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unlimited") { return .unlimited(try Dropbox.TeamLogDeviceApprovalsPolicyUnlimited.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .limited(let value): try Dropbox.TeamLogDeviceApprovalsPolicyLimited.coder.json(value)
                case .unlimited(let value): try Dropbox.TeamLogDeviceApprovalsPolicyUnlimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
