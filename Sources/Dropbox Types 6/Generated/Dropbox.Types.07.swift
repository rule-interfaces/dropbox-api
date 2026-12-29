public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogLabelType: Hashable, Sendable, JSON.Coded {
        indirect case personalInformation(Dropbox.TeamLogLabelTypePersonalInformation)
        indirect case testOnly(Dropbox.TeamLogLabelTypeTestOnly)
        indirect case userDefinedTag(Dropbox.TeamLogLabelTypeUserDefinedTag)
        case other(JSON)
    }
}

extension Dropbox.TeamLogLabelType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("personal_information") { return .personalInformation(try Dropbox.TeamLogLabelTypePersonalInformation.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("test_only") { return .testOnly(try Dropbox.TeamLogLabelTypeTestOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_defined_tag") { return .userDefinedTag(try Dropbox.TeamLogLabelTypeUserDefinedTag.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .personalInformation(let value): try Dropbox.TeamLogLabelTypePersonalInformation.coder.json(value)
                case .testOnly(let value): try Dropbox.TeamLogLabelTypeTestOnly.coder.json(value)
                case .userDefinedTag(let value): try Dropbox.TeamLogLabelTypeUserDefinedTag.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
