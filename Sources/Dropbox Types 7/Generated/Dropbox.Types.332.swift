public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTrustedNonTeamMemberType: Hashable, Sendable, JSON.Coded {
        indirect case enterpriseAdmin(Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin)
        indirect case multiInstanceAdmin(Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTrustedNonTeamMemberType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("enterprise_admin") { return .enterpriseAdmin(try Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("multi_instance_admin") {
                    return .multiInstanceAdmin(try Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enterpriseAdmin(let value): try Dropbox.TeamLogTrustedNonTeamMemberTypeEnterpriseAdmin.coder.json(value)
                case .multiInstanceAdmin(let value): try Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
