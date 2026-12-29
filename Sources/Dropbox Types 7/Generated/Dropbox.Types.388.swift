public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSignTemplateCreationPermissionPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogSignTemplateCreationPermissionPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogSignTemplateCreationPermissionPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSignTemplateCreationPermissionPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogSignTemplateCreationPermissionPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogSignTemplateCreationPermissionPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogSignTemplateCreationPermissionPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogSignTemplateCreationPermissionPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
