public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesFileProviderMigrationPolicyState: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled)
        indirect case enabled(Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled)
        indirect case `default`(Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault)
        indirect case immediate(Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesFileProviderMigrationPolicyState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("immediate") { return .immediate(try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateEnabled.coder.json(value)
                case .`default`(let value): try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateDefault.coder.json(value)
                case .immediate(let value): try Dropbox.TeamPoliciesFileProviderMigrationPolicyStateImmediate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
