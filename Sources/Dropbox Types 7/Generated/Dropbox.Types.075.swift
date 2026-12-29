public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesEmmState: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesEmmStateDisabled)
        indirect case optional(Dropbox.TeamPoliciesEmmStateOptional)
        indirect case required(Dropbox.TeamPoliciesEmmStateRequired)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesEmmState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesEmmStateDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("optional") { return .optional(try Dropbox.TeamPoliciesEmmStateOptional.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("required") { return .required(try Dropbox.TeamPoliciesEmmStateRequired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesEmmStateDisabled.coder.json(value)
                case .optional(let value): try Dropbox.TeamPoliciesEmmStateOptional.coder.json(value)
                case .required(let value): try Dropbox.TeamPoliciesEmmStateRequired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
