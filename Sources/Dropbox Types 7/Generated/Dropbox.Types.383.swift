public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharingMemberPolicy: Hashable, Sendable, JSON.Coded {
        indirect case allow(Dropbox.TeamLogSharingMemberPolicyAllow)
        indirect case forbid(Dropbox.TeamLogSharingMemberPolicyForbid)
        indirect case forbidWithExclusions(Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharingMemberPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allow") { return .allow(try Dropbox.TeamLogSharingMemberPolicyAllow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("forbid") { return .forbid(try Dropbox.TeamLogSharingMemberPolicyForbid.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("forbid_with_exclusions") {
                    return .forbidWithExclusions(try Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allow(let value): try Dropbox.TeamLogSharingMemberPolicyAllow.coder.json(value)
                case .forbid(let value): try Dropbox.TeamLogSharingMemberPolicyForbid.coder.json(value)
                case .forbidWithExclusions(let value): try Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
