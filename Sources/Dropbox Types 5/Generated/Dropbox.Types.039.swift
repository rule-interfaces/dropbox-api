public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSyncSettingArg: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.FilesSyncSettingArgDefault)
        indirect case notSynced(Dropbox.FilesSyncSettingArgNotSynced)
        case other(JSON)
    }
}

extension Dropbox.FilesSyncSettingArg {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.FilesSyncSettingArgDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_synced") { return .notSynced(try Dropbox.FilesSyncSettingArgNotSynced.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.FilesSyncSettingArgDefault.coder.json(value)
                case .notSynced(let value): try Dropbox.FilesSyncSettingArgNotSynced.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
