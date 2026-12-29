public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTimeUnit: Hashable, Sendable, JSON.Coded {
        indirect case days(Dropbox.TeamLogTimeUnitDays)
        indirect case hours(Dropbox.TeamLogTimeUnitHours)
        indirect case milliseconds(Dropbox.TeamLogTimeUnitMilliseconds)
        indirect case minutes(Dropbox.TeamLogTimeUnitMinutes)
        indirect case months(Dropbox.TeamLogTimeUnitMonths)
        indirect case seconds(Dropbox.TeamLogTimeUnitSeconds)
        indirect case weeks(Dropbox.TeamLogTimeUnitWeeks)
        indirect case years(Dropbox.TeamLogTimeUnitYears)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTimeUnit {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("days") { return .days(try Dropbox.TeamLogTimeUnitDays.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("hours") { return .hours(try Dropbox.TeamLogTimeUnitHours.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("milliseconds") { return .milliseconds(try Dropbox.TeamLogTimeUnitMilliseconds.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("minutes") { return .minutes(try Dropbox.TeamLogTimeUnitMinutes.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("months") { return .months(try Dropbox.TeamLogTimeUnitMonths.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("seconds") { return .seconds(try Dropbox.TeamLogTimeUnitSeconds.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("weeks") { return .weeks(try Dropbox.TeamLogTimeUnitWeeks.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("years") { return .years(try Dropbox.TeamLogTimeUnitYears.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .days(let value): try Dropbox.TeamLogTimeUnitDays.coder.json(value)
                case .hours(let value): try Dropbox.TeamLogTimeUnitHours.coder.json(value)
                case .milliseconds(let value): try Dropbox.TeamLogTimeUnitMilliseconds.coder.json(value)
                case .minutes(let value): try Dropbox.TeamLogTimeUnitMinutes.coder.json(value)
                case .months(let value): try Dropbox.TeamLogTimeUnitMonths.coder.json(value)
                case .seconds(let value): try Dropbox.TeamLogTimeUnitSeconds.coder.json(value)
                case .weeks(let value): try Dropbox.TeamLogTimeUnitWeeks.coder.json(value)
                case .years(let value): try Dropbox.TeamLogTimeUnitYears.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
