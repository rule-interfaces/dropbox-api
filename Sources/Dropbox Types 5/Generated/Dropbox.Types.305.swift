public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDefaultTeamFolderSyncPolicy: Hashable, Sendable, JSON.Coded {
        indirect case doNotSync(Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync)
        indirect case sync(Dropbox.TeamLogDefaultTeamFolderSyncPolicySync)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDefaultTeamFolderSyncPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("do_not_sync") { return .doNotSync(try Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sync") { return .sync(try Dropbox.TeamLogDefaultTeamFolderSyncPolicySync.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .doNotSync(let value): try Dropbox.TeamLogDefaultTeamFolderSyncPolicyDoNotSync.coder.json(value)
                case .sync(let value): try Dropbox.TeamLogDefaultTeamFolderSyncPolicySync.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
