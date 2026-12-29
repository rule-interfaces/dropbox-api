public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFederationStatusChangeAdditionalInfo: Hashable, Sendable, JSON.Coded {
        indirect case connectedTeamName(Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName)
        indirect case nonTrustedTeamDetails(Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails)
        indirect case organizationName(Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("connected_team_name") {
                    return .connectedTeamName(try Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("non_trusted_team_details") {
                    return .nonTrustedTeamDetails(try Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("organization_name") {
                    return .organizationName(try Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .connectedTeamName(let value): try Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName.coder.json(value)
                case .nonTrustedTeamDetails(let value): try Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails.coder.json(value)
                case .organizationName(let value): try Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
