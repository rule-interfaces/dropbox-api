public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminAlertSeverityEnum: Hashable, Sendable, JSON.Coded {
        indirect case high(Dropbox.TeamLogAdminAlertSeverityEnumHigh)
        indirect case info(Dropbox.TeamLogAdminAlertSeverityEnumInfo)
        indirect case low(Dropbox.TeamLogAdminAlertSeverityEnumLow)
        indirect case medium(Dropbox.TeamLogAdminAlertSeverityEnumMedium)
        indirect case na(Dropbox.TeamLogAdminAlertSeverityEnumNa)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminAlertSeverityEnum {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("high") { return .high(try Dropbox.TeamLogAdminAlertSeverityEnumHigh.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("info") { return .info(try Dropbox.TeamLogAdminAlertSeverityEnumInfo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("low") { return .low(try Dropbox.TeamLogAdminAlertSeverityEnumLow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("medium") { return .medium(try Dropbox.TeamLogAdminAlertSeverityEnumMedium.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("na") { return .na(try Dropbox.TeamLogAdminAlertSeverityEnumNa.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .high(let value): try Dropbox.TeamLogAdminAlertSeverityEnumHigh.coder.json(value)
                case .info(let value): try Dropbox.TeamLogAdminAlertSeverityEnumInfo.coder.json(value)
                case .low(let value): try Dropbox.TeamLogAdminAlertSeverityEnumLow.coder.json(value)
                case .medium(let value): try Dropbox.TeamLogAdminAlertSeverityEnumMedium.coder.json(value)
                case .na(let value): try Dropbox.TeamLogAdminAlertSeverityEnumNa.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
