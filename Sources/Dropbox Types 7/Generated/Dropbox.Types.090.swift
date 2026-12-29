public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamUploadApiRateLimitValue: Hashable, Sendable, JSON.Coded {
        indirect case unlimited(Dropbox.TeamUploadApiRateLimitValueUnlimited)
        indirect case limit(Dropbox.TeamUploadApiRateLimitValueLimit)
        case other(JSON)
    }
}

extension Dropbox.TeamUploadApiRateLimitValue {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("unlimited") { return .unlimited(try Dropbox.TeamUploadApiRateLimitValueUnlimited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("limit") { return .limit(try Dropbox.TeamUploadApiRateLimitValueLimit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .unlimited(let value): try Dropbox.TeamUploadApiRateLimitValueUnlimited.coder.json(value)
                case .limit(let value): try Dropbox.TeamUploadApiRateLimitValueLimit.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
