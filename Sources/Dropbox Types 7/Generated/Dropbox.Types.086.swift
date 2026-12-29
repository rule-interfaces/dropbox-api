public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesDefaultLinkExpirationDaysPolicy: Hashable, Sendable, JSON.Coded {
        indirect case none(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyNone)
        indirect case day1(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1)
        indirect case day3(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay3)
        indirect case day7(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7)
        indirect case day30(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay30)
        indirect case day90(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90)
        indirect case day180(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180)
        indirect case year1(Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("none") { return .none(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyNone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_1") { return .day1(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_3") { return .day3(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay3.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_7") { return .day7(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_30") { return .day30(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay30.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_90") { return .day90(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_180") { return .day180(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("year_1") { return .year1(try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .none(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyNone.coder.json(value)
                case .day1(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1.coder.json(value)
                case .day3(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay3.coder.json(value)
                case .day7(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7.coder.json(value)
                case .day30(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay30.coder.json(value)
                case .day90(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90.coder.json(value)
                case .day180(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180.coder.json(value)
                case .year1(let value): try Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
