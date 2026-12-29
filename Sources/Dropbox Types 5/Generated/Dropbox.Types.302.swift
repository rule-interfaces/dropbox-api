public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogComputerBackupPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogComputerBackupPolicyDefault)
        indirect case disabled(Dropbox.TeamLogComputerBackupPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogComputerBackupPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogComputerBackupPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogComputerBackupPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogComputerBackupPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogComputerBackupPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogComputerBackupPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogComputerBackupPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogComputerBackupPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
