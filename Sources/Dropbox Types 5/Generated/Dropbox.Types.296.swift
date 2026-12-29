public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminConsoleAppPermission: Hashable, Sendable, JSON.Coded {
        indirect case defaultForListedApps(Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps)
        indirect case defaultForUnlistedApps(Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminConsoleAppPermission {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default_for_listed_apps") {
                    return .defaultForListedApps(try Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("default_for_unlisted_apps") {
                    return .defaultForUnlistedApps(try Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultForListedApps(let value): try Dropbox.TeamLogAdminConsoleAppPermissionDefaultForListedApps.coder.json(value)
                case .defaultForUnlistedApps(let value): try Dropbox.TeamLogAdminConsoleAppPermissionDefaultForUnlistedApps.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
