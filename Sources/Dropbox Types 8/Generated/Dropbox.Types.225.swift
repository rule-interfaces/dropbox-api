public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamLogWebSessionsFixedLengthPolicy: Hashable, Sendable, JSON.Coded {
        indirect case defined(Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined)
        indirect case undefined(Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined)
        case other(JSON)
    }
}

extension Dropbox.TeamLogWebSessionsFixedLengthPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("defined") { return .defined(try Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("undefined") { return .undefined(try Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defined(let value): try Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined.coder.json(value)
                case .undefined(let value): try Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
