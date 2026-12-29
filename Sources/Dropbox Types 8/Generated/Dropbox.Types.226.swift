public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamLogWebSessionsIdleLengthPolicy: Hashable, Sendable, JSON.Coded {
        indirect case defined(Dropbox.TeamLogWebSessionsIdleLengthPolicyDefined)
        indirect case undefined(Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined)
        case other(JSON)
    }
}

extension Dropbox.TeamLogWebSessionsIdleLengthPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("defined") { return .defined(try Dropbox.TeamLogWebSessionsIdleLengthPolicyDefined.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("undefined") { return .undefined(try Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defined(let value): try Dropbox.TeamLogWebSessionsIdleLengthPolicyDefined.coder.json(value)
                case .undefined(let value): try Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
