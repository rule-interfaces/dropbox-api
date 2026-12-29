public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogExternalDriveBackupPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogExternalDriveBackupPolicyDefault)
        indirect case disabled(Dropbox.TeamLogExternalDriveBackupPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogExternalDriveBackupPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogExternalDriveBackupPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogExternalDriveBackupPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogExternalDriveBackupPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogExternalDriveBackupPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogExternalDriveBackupPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogExternalDriveBackupPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogExternalDriveBackupPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
