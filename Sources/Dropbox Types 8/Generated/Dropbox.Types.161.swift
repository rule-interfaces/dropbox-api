public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesLockFileError: Hashable, Sendable, JSON.Coded {
        indirect case pathLookup(Dropbox.FilesLockFileErrorPathLookup)
        indirect case tooManyWriteOperations(Dropbox.FilesLockFileErrorTooManyWriteOperations)
        indirect case tooManyFiles(Dropbox.FilesLockFileErrorTooManyFiles)
        indirect case noWritePermission(Dropbox.FilesLockFileErrorNoWritePermission)
        indirect case cannotBeLocked(Dropbox.FilesLockFileErrorCannotBeLocked)
        indirect case fileNotShared(Dropbox.FilesLockFileErrorFileNotShared)
        indirect case lockConflict(Dropbox.FilesLockFileErrorLockConflict)
        indirect case internalError(Dropbox.FilesLockFileErrorInternalError)
        case other(JSON)
    }
}

extension Dropbox.FilesLockFileError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path_lookup") { return .pathLookup(try Dropbox.FilesLockFileErrorPathLookup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("lock_conflict") { return .lockConflict(try Dropbox.FilesLockFileErrorLockConflict.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_write_operations") {
                    return .tooManyWriteOperations(try Dropbox.FilesLockFileErrorTooManyWriteOperations.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.FilesLockFileErrorTooManyFiles.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_write_permission") { return .noWritePermission(try Dropbox.FilesLockFileErrorNoWritePermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cannot_be_locked") { return .cannotBeLocked(try Dropbox.FilesLockFileErrorCannotBeLocked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_not_shared") { return .fileNotShared(try Dropbox.FilesLockFileErrorFileNotShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("internal_error") { return .internalError(try Dropbox.FilesLockFileErrorInternalError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pathLookup(let value): try Dropbox.FilesLockFileErrorPathLookup.coder.json(value)
                case .tooManyWriteOperations(let value): try Dropbox.FilesLockFileErrorTooManyWriteOperations.coder.json(value)
                case .tooManyFiles(let value): try Dropbox.FilesLockFileErrorTooManyFiles.coder.json(value)
                case .noWritePermission(let value): try Dropbox.FilesLockFileErrorNoWritePermission.coder.json(value)
                case .cannotBeLocked(let value): try Dropbox.FilesLockFileErrorCannotBeLocked.coder.json(value)
                case .fileNotShared(let value): try Dropbox.FilesLockFileErrorFileNotShared.coder.json(value)
                case .lockConflict(let value): try Dropbox.FilesLockFileErrorLockConflict.coder.json(value)
                case .internalError(let value): try Dropbox.FilesLockFileErrorInternalError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
