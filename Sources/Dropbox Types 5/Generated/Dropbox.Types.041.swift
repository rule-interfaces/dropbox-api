public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FileRequestsGracePeriodRequest: Hashable, Sendable, JSON.Coded {
        indirect case oneDay(Dropbox.FileRequestsGracePeriodOneDay)
        indirect case twoDays(Dropbox.FileRequestsGracePeriodTwoDays)
        indirect case sevenDays(Dropbox.FileRequestsGracePeriodSevenDays)
        indirect case thirtyDays(Dropbox.FileRequestsGracePeriodThirtyDays)
        indirect case always(Dropbox.FileRequestsGracePeriodAlways)
        case other(JSON)
    }
}

extension Dropbox.FileRequestsGracePeriodRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("one_day") { return .oneDay(try Dropbox.FileRequestsGracePeriodOneDay.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("two_days") { return .twoDays(try Dropbox.FileRequestsGracePeriodTwoDays.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("seven_days") { return .sevenDays(try Dropbox.FileRequestsGracePeriodSevenDays.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("thirty_days") { return .thirtyDays(try Dropbox.FileRequestsGracePeriodThirtyDays.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("always") { return .always(try Dropbox.FileRequestsGracePeriodAlways.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oneDay(let value): try Dropbox.FileRequestsGracePeriodOneDay.coder.json(value)
                case .twoDays(let value): try Dropbox.FileRequestsGracePeriodTwoDays.coder.json(value)
                case .sevenDays(let value): try Dropbox.FileRequestsGracePeriodSevenDays.coder.json(value)
                case .thirtyDays(let value): try Dropbox.FileRequestsGracePeriodThirtyDays.coder.json(value)
                case .always(let value): try Dropbox.FileRequestsGracePeriodAlways.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
