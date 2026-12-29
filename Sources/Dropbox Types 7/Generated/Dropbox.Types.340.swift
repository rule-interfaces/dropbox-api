public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSpaceLimitsStatus: Hashable, Sendable, JSON.Coded {
        indirect case nearQuota(Dropbox.TeamLogSpaceLimitsStatusNearQuota)
        indirect case overQuota(Dropbox.TeamLogSpaceLimitsStatusOverQuota)
        indirect case withinQuota(Dropbox.TeamLogSpaceLimitsStatusWithinQuota)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSpaceLimitsStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("near_quota") { return .nearQuota(try Dropbox.TeamLogSpaceLimitsStatusNearQuota.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("over_quota") { return .overQuota(try Dropbox.TeamLogSpaceLimitsStatusOverQuota.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("within_quota") { return .withinQuota(try Dropbox.TeamLogSpaceLimitsStatusWithinQuota.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .nearQuota(let value): try Dropbox.TeamLogSpaceLimitsStatusNearQuota.coder.json(value)
                case .overQuota(let value): try Dropbox.TeamLogSpaceLimitsStatusOverQuota.coder.json(value)
                case .withinQuota(let value): try Dropbox.TeamLogSpaceLimitsStatusWithinQuota.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
