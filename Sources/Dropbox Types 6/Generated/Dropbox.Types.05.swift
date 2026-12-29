public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogExternalDriveBackupStatus: Hashable, Sendable, JSON.Coded {
        indirect case broken(Dropbox.TeamLogExternalDriveBackupStatusBroken)
        indirect case created(Dropbox.TeamLogExternalDriveBackupStatusCreated)
        indirect case createdOrBroken(Dropbox.TeamLogExternalDriveBackupStatusCreatedOrBroken)
        indirect case deleted(Dropbox.TeamLogExternalDriveBackupStatusDeleted)
        indirect case empty(Dropbox.TeamLogExternalDriveBackupStatusEmpty)
        indirect case unknown(Dropbox.TeamLogExternalDriveBackupStatusUnknown)
        case other(JSON)
    }
}

extension Dropbox.TeamLogExternalDriveBackupStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("broken") { return .broken(try Dropbox.TeamLogExternalDriveBackupStatusBroken.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("created") { return .created(try Dropbox.TeamLogExternalDriveBackupStatusCreated.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("created_or_broken") { return .createdOrBroken(try Dropbox.TeamLogExternalDriveBackupStatusCreatedOrBroken.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("deleted") { return .deleted(try Dropbox.TeamLogExternalDriveBackupStatusDeleted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("empty") { return .empty(try Dropbox.TeamLogExternalDriveBackupStatusEmpty.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unknown") { return .unknown(try Dropbox.TeamLogExternalDriveBackupStatusUnknown.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .broken(let value): try Dropbox.TeamLogExternalDriveBackupStatusBroken.coder.json(value)
                case .created(let value): try Dropbox.TeamLogExternalDriveBackupStatusCreated.coder.json(value)
                case .createdOrBroken(let value): try Dropbox.TeamLogExternalDriveBackupStatusCreatedOrBroken.coder.json(value)
                case .deleted(let value): try Dropbox.TeamLogExternalDriveBackupStatusDeleted.coder.json(value)
                case .empty(let value): try Dropbox.TeamLogExternalDriveBackupStatusEmpty.coder.json(value)
                case .unknown(let value): try Dropbox.TeamLogExternalDriveBackupStatusUnknown.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
