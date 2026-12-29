public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogActorLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case admin(Dropbox.TeamLogActorLogInfoAdmin)
        indirect case anonymous(Dropbox.TeamLogActorLogInfoAnonymous)
        indirect case app(Dropbox.TeamLogActorLogInfoApp)
        indirect case dropbox(Dropbox.TeamLogActorLogInfoDropbox)
        indirect case reseller(Dropbox.TeamLogActorLogInfoReseller)
        indirect case user(Dropbox.TeamLogActorLogInfoUser)
        case other(JSON)
    }
}

extension Dropbox.TeamLogActorLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("reseller") { return .reseller(try Dropbox.TeamLogActorLogInfoReseller.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("admin") { return .admin(try Dropbox.TeamLogActorLogInfoAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("app") { return .app(try Dropbox.TeamLogActorLogInfoApp.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user") { return .user(try Dropbox.TeamLogActorLogInfoUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("anonymous") { return .anonymous(try Dropbox.TeamLogActorLogInfoAnonymous.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dropbox") { return .dropbox(try Dropbox.TeamLogActorLogInfoDropbox.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .admin(let value): try Dropbox.TeamLogActorLogInfoAdmin.coder.json(value)
                case .anonymous(let value): try Dropbox.TeamLogActorLogInfoAnonymous.coder.json(value)
                case .app(let value): try Dropbox.TeamLogActorLogInfoApp.coder.json(value)
                case .dropbox(let value): try Dropbox.TeamLogActorLogInfoDropbox.coder.json(value)
                case .reseller(let value): try Dropbox.TeamLogActorLogInfoReseller.coder.json(value)
                case .user(let value): try Dropbox.TeamLogActorLogInfoUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
