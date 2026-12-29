public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPolicyType: Hashable, Sendable, JSON.Coded {
        indirect case disposition(Dropbox.TeamLogPolicyTypeDisposition)
        indirect case retention(Dropbox.TeamLogPolicyTypeRetention)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPolicyType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disposition") { return .disposition(try Dropbox.TeamLogPolicyTypeDisposition.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("retention") { return .retention(try Dropbox.TeamLogPolicyTypeRetention.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disposition(let value): try Dropbox.TeamLogPolicyTypeDisposition.coder.json(value)
                case .retention(let value): try Dropbox.TeamLogPolicyTypeRetention.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
