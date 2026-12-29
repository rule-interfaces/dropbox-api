public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDefaultLinkExpirationDaysPolicy: Hashable, Sendable, JSON.Coded {
        indirect case day1(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1)
        indirect case day180(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay180)
        indirect case day3(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3)
        indirect case day30(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30)
        indirect case day7(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7)
        indirect case day90(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90)
        indirect case none(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone)
        indirect case year1(Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("day_1") { return .day1(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_180") { return .day180(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay180.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_3") { return .day3(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_30") { return .day30(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_7") { return .day7(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("day_90") { return .day90(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("none") { return .none(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("year_1") { return .year1(try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .day1(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1.coder.json(value)
                case .day180(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay180.coder.json(value)
                case .day3(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3.coder.json(value)
                case .day30(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30.coder.json(value)
                case .day7(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7.coder.json(value)
                case .day90(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90.coder.json(value)
                case .none(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone.coder.json(value)
                case .year1(let value): try Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
