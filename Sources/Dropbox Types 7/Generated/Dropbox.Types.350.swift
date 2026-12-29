public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSharedLinkVisibility: Hashable, Sendable, JSON.Coded {
        indirect case noOne(Dropbox.TeamLogSharedLinkVisibilityNoOne)
        indirect case password(Dropbox.TeamLogSharedLinkVisibilityPassword)
        indirect case `public`(Dropbox.TeamLogSharedLinkVisibilityPublic)
        indirect case teamOnly(Dropbox.TeamLogSharedLinkVisibilityTeamOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSharedLinkVisibility {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("no_one") { return .noOne(try Dropbox.TeamLogSharedLinkVisibilityNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.TeamLogSharedLinkVisibilityPassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.TeamLogSharedLinkVisibilityPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_only") { return .teamOnly(try Dropbox.TeamLogSharedLinkVisibilityTeamOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noOne(let value): try Dropbox.TeamLogSharedLinkVisibilityNoOne.coder.json(value)
                case .password(let value): try Dropbox.TeamLogSharedLinkVisibilityPassword.coder.json(value)
                case .`public`(let value): try Dropbox.TeamLogSharedLinkVisibilityPublic.coder.json(value)
                case .teamOnly(let value): try Dropbox.TeamLogSharedLinkVisibilityTeamOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
