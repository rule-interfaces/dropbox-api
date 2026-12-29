public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFedExtraDetails: Hashable, Sendable, JSON.Coded {
        indirect case organization(Dropbox.TeamLogFedExtraDetailsOrganization)
        indirect case team(Dropbox.TeamLogFedExtraDetailsTeam)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFedExtraDetails {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("organization") { return .organization(try Dropbox.TeamLogFedExtraDetailsOrganization.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.TeamLogFedExtraDetailsTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try Dropbox.TeamLogFedExtraDetailsOrganization.coder.json(value)
                case .team(let value): try Dropbox.TeamLogFedExtraDetailsTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
