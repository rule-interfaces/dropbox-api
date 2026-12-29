public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSsoPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesSsoPolicyDisabled)
        indirect case optional(Dropbox.TeamPoliciesSsoPolicyOptional)
        indirect case required(Dropbox.TeamPoliciesSsoPolicyRequired)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSsoPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesSsoPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("optional") { return .optional(try Dropbox.TeamPoliciesSsoPolicyOptional.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("required") { return .required(try Dropbox.TeamPoliciesSsoPolicyRequired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesSsoPolicyDisabled.coder.json(value)
                case .optional(let value): try Dropbox.TeamPoliciesSsoPolicyOptional.coder.json(value)
                case .required(let value): try Dropbox.TeamPoliciesSsoPolicyRequired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
