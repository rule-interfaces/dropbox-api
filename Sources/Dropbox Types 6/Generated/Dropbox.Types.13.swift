public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMediaHubSharedLinkAudience: Hashable, Sendable, JSON.Coded {
        indirect case noOne(Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne)
        indirect case `public`(Dropbox.TeamLogMediaHubSharedLinkAudiencePublic)
        indirect case publicLoggedInOnly(Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly)
        indirect case teamOnly(Dropbox.TeamLogMediaHubSharedLinkAudienceTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMediaHubSharedLinkAudience {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("no_one") { return .noOne(try Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.TeamLogMediaHubSharedLinkAudiencePublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("public_logged_in_only") {
                    return .publicLoggedInOnly(try Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogMediaHubSharedLinkAudienceTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noOne(let value): try Dropbox.TeamLogMediaHubSharedLinkAudienceNoOne.coder.json(value)
                case .`public`(let value): try Dropbox.TeamLogMediaHubSharedLinkAudiencePublic.coder.json(value)
                case .publicLoggedInOnly(let value): try Dropbox.TeamLogMediaHubSharedLinkAudiencePublicLoggedInOnly.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogMediaHubSharedLinkAudienceTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
