public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFlexibleFileNamesPolicy: Hashable, Sendable, JSON.Coded {
        indirect case off(Dropbox.TeamLogFlexibleFileNamesPolicyOff)
        indirect case offDefault(Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault)
        indirect case optional(Dropbox.TeamLogFlexibleFileNamesPolicyOptional)
        indirect case optionalDefault(Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault)
        indirect case required(Dropbox.TeamLogFlexibleFileNamesPolicyRequired)
        indirect case requiredDefault(Dropbox.TeamLogFlexibleFileNamesPolicyRequiredDefault)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamLogFlexibleFileNamesPolicyOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("off_default") { return .offDefault(try Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("optional") { return .optional(try Dropbox.TeamLogFlexibleFileNamesPolicyOptional.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("optional_default") { return .optionalDefault(try Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("required") { return .required(try Dropbox.TeamLogFlexibleFileNamesPolicyRequired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("required_default") { return .requiredDefault(try Dropbox.TeamLogFlexibleFileNamesPolicyRequiredDefault.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try Dropbox.TeamLogFlexibleFileNamesPolicyOff.coder.json(value)
                case .offDefault(let value): try Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault.coder.json(value)
                case .optional(let value): try Dropbox.TeamLogFlexibleFileNamesPolicyOptional.coder.json(value)
                case .optionalDefault(let value): try Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault.coder.json(value)
                case .required(let value): try Dropbox.TeamLogFlexibleFileNamesPolicyRequired.coder.json(value)
                case .requiredDefault(let value): try Dropbox.TeamLogFlexibleFileNamesPolicyRequiredDefault.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
