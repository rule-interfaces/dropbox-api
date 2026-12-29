public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminAlertingAlertStatePolicy: Hashable, Sendable, JSON.Coded {
        indirect case off(Dropbox.TeamLogAdminAlertingAlertStatePolicyOff)
        indirect case on(Dropbox.TeamLogAdminAlertingAlertStatePolicyOn)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminAlertingAlertStatePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamLogAdminAlertingAlertStatePolicyOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("on") { return .on(try Dropbox.TeamLogAdminAlertingAlertStatePolicyOn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try Dropbox.TeamLogAdminAlertingAlertStatePolicyOff.coder.json(value)
                case .on(let value): try Dropbox.TeamLogAdminAlertingAlertStatePolicyOn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
