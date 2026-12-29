public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogAccessMethodLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case adminConsole(Dropbox.TeamLogAccessMethodLogInfoAdminConsole)
        indirect case api(Dropbox.TeamLogAccessMethodLogInfoApi)
        indirect case contentManager(Dropbox.TeamLogAccessMethodLogInfoContentManager)
        indirect case endUser(Dropbox.TeamLogAccessMethodLogInfoEndUser)
        indirect case enterpriseConsole(Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole)
        indirect case signInAs(Dropbox.TeamLogAccessMethodLogInfoSignInAs)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAccessMethodLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("api") { return .api(try Dropbox.TeamLogAccessMethodLogInfoApi.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("end_user") { return .endUser(try Dropbox.TeamLogAccessMethodLogInfoEndUser.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("admin_console") { return .adminConsole(try Dropbox.TeamLogAccessMethodLogInfoAdminConsole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("content_manager") { return .contentManager(try Dropbox.TeamLogAccessMethodLogInfoContentManager.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enterprise_console") { return .enterpriseConsole(try Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sign_in_as") { return .signInAs(try Dropbox.TeamLogAccessMethodLogInfoSignInAs.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminConsole(let value): try Dropbox.TeamLogAccessMethodLogInfoAdminConsole.coder.json(value)
                case .api(let value): try Dropbox.TeamLogAccessMethodLogInfoApi.coder.json(value)
                case .contentManager(let value): try Dropbox.TeamLogAccessMethodLogInfoContentManager.coder.json(value)
                case .endUser(let value): try Dropbox.TeamLogAccessMethodLogInfoEndUser.coder.json(value)
                case .enterpriseConsole(let value): try Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole.coder.json(value)
                case .signInAs(let value): try Dropbox.TeamLogAccessMethodLogInfoSignInAs.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
