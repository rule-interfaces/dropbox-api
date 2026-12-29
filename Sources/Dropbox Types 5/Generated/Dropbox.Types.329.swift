public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminAlertingAlertSensitivity: Hashable, Sendable, JSON.Coded {
        indirect case high(Dropbox.TeamLogAdminAlertingAlertSensitivityHigh)
        indirect case highest(Dropbox.TeamLogAdminAlertingAlertSensitivityHighest)
        indirect case invalid(Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid)
        indirect case low(Dropbox.TeamLogAdminAlertingAlertSensitivityLow)
        indirect case lowest(Dropbox.TeamLogAdminAlertingAlertSensitivityLowest)
        indirect case medium(Dropbox.TeamLogAdminAlertingAlertSensitivityMedium)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminAlertingAlertSensitivity {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("high") { return .high(try Dropbox.TeamLogAdminAlertingAlertSensitivityHigh.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("highest") { return .highest(try Dropbox.TeamLogAdminAlertingAlertSensitivityHighest.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid") { return .invalid(try Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("low") { return .low(try Dropbox.TeamLogAdminAlertingAlertSensitivityLow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("lowest") { return .lowest(try Dropbox.TeamLogAdminAlertingAlertSensitivityLowest.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("medium") { return .medium(try Dropbox.TeamLogAdminAlertingAlertSensitivityMedium.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .high(let value): try Dropbox.TeamLogAdminAlertingAlertSensitivityHigh.coder.json(value)
                case .highest(let value): try Dropbox.TeamLogAdminAlertingAlertSensitivityHighest.coder.json(value)
                case .invalid(let value): try Dropbox.TeamLogAdminAlertingAlertSensitivityInvalid.coder.json(value)
                case .low(let value): try Dropbox.TeamLogAdminAlertingAlertSensitivityLow.coder.json(value)
                case .lowest(let value): try Dropbox.TeamLogAdminAlertingAlertSensitivityLowest.coder.json(value)
                case .medium(let value): try Dropbox.TeamLogAdminAlertingAlertSensitivityMedium.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
