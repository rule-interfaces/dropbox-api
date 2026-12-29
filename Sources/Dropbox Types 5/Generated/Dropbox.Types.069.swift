public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingLinkAudienceRequest: Hashable, Sendable, JSON.Coded {
        indirect case `public`(Dropbox.SharingLinkAudiencePublic)
        indirect case team(Dropbox.SharingLinkAudienceTeam)
        indirect case noOne(Dropbox.SharingLinkAudienceNoOne)
        indirect case password(Dropbox.SharingLinkAudiencePassword)
        indirect case members(Dropbox.SharingLinkAudienceMembers)
        indirect case publicLoggedInOnly(Dropbox.SharingLinkAudiencePublicLoggedInOnly)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkAudienceRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.SharingLinkAudiencePublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.SharingLinkAudienceTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_one") { return .noOne(try Dropbox.SharingLinkAudienceNoOne.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("password") { return .password(try Dropbox.SharingLinkAudiencePassword.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("members") { return .members(try Dropbox.SharingLinkAudienceMembers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("public_logged_in_only") { return .publicLoggedInOnly(try Dropbox.SharingLinkAudiencePublicLoggedInOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`public`(let value): try Dropbox.SharingLinkAudiencePublic.coder.json(value)
                case .team(let value): try Dropbox.SharingLinkAudienceTeam.coder.json(value)
                case .noOne(let value): try Dropbox.SharingLinkAudienceNoOne.coder.json(value)
                case .password(let value): try Dropbox.SharingLinkAudiencePassword.coder.json(value)
                case .members(let value): try Dropbox.SharingLinkAudienceMembers.coder.json(value)
                case .publicLoggedInOnly(let value): try Dropbox.SharingLinkAudiencePublicLoggedInOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
