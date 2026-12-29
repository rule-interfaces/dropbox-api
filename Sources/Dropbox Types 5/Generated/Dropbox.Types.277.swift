public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminAlertGeneralStateEnum: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamLogAdminAlertGeneralStateEnumActive)
        indirect case dismissed(Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed)
        indirect case inProgress(Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress)
        indirect case na(Dropbox.TeamLogAdminAlertGeneralStateEnumNa)
        indirect case resolved(Dropbox.TeamLogAdminAlertGeneralStateEnumResolved)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminAlertGeneralStateEnum {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamLogAdminAlertGeneralStateEnumActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dismissed") { return .dismissed(try Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("na") { return .na(try Dropbox.TeamLogAdminAlertGeneralStateEnumNa.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("resolved") { return .resolved(try Dropbox.TeamLogAdminAlertGeneralStateEnumResolved.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamLogAdminAlertGeneralStateEnumActive.coder.json(value)
                case .dismissed(let value): try Dropbox.TeamLogAdminAlertGeneralStateEnumDismissed.coder.json(value)
                case .inProgress(let value): try Dropbox.TeamLogAdminAlertGeneralStateEnumInProgress.coder.json(value)
                case .na(let value): try Dropbox.TeamLogAdminAlertGeneralStateEnumNa.coder.json(value)
                case .resolved(let value): try Dropbox.TeamLogAdminAlertGeneralStateEnumResolved.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
