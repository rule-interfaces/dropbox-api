public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSyncSetting: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.FilesSyncSettingDefault)
        indirect case notSynced(Dropbox.FilesSyncSettingNotSynced)
        indirect case notSyncedInactive(Dropbox.FilesSyncSettingNotSyncedInactive)
        case other(JSON)
    }
}

extension Dropbox.FilesSyncSetting {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.FilesSyncSettingDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_synced") { return .notSynced(try Dropbox.FilesSyncSettingNotSynced.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_synced_inactive") { return .notSyncedInactive(try Dropbox.FilesSyncSettingNotSyncedInactive.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.FilesSyncSettingDefault.coder.json(value)
                case .notSynced(let value): try Dropbox.FilesSyncSettingNotSynced.coder.json(value)
                case .notSyncedInactive(let value): try Dropbox.FilesSyncSettingNotSyncedInactive.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
