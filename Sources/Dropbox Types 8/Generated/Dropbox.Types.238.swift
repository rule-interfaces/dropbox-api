public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesRelocationError: Hashable, Sendable, JSON.Coded {
        indirect case fromLookup(Dropbox.FilesRelocationErrorFromLookup)
        indirect case fromWrite(Dropbox.FilesRelocationErrorFromWrite)
        indirect case to(Dropbox.FilesRelocationErrorTo)
        indirect case cantCopySharedFolder(Dropbox.FilesRelocationErrorCantCopySharedFolder)
        indirect case cantNestSharedFolder(Dropbox.FilesRelocationErrorCantNestSharedFolder)
        indirect case cantMoveFolderIntoItself(Dropbox.FilesRelocationErrorCantMoveFolderIntoItself)
        indirect case tooManyFiles(Dropbox.FilesRelocationErrorTooManyFiles)
        indirect case duplicatedOrNestedPaths(Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths)
        indirect case cantTransferOwnership(Dropbox.FilesRelocationErrorCantTransferOwnership)
        indirect case insufficientQuota(Dropbox.FilesRelocationErrorInsufficientQuota)
        indirect case internalError(Dropbox.FilesRelocationErrorInternalError)
        indirect case cantMoveSharedFolder(Dropbox.FilesRelocationErrorCantMoveSharedFolder)
        indirect case cantMoveIntoVault(Dropbox.FilesRelocationErrorCantMoveIntoVault)
        indirect case cantMoveIntoFamily(Dropbox.FilesRelocationErrorCantMoveIntoFamily)
        indirect case teamFolderInsufficientQuota(Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota)
        indirect case memberFolderInsufficientQuota(Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("from_lookup") { return .fromLookup(try Dropbox.FilesRelocationErrorFromLookup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("from_write") { return .fromWrite(try Dropbox.FilesRelocationErrorFromWrite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("to") { return .to(try Dropbox.FilesRelocationErrorTo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_into_vault") { return .cantMoveIntoVault(try Dropbox.FilesRelocationErrorCantMoveIntoVault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_into_family") { return .cantMoveIntoFamily(try Dropbox.FilesRelocationErrorCantMoveIntoFamily.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_copy_shared_folder") { return .cantCopySharedFolder(try Dropbox.FilesRelocationErrorCantCopySharedFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_nest_shared_folder") { return .cantNestSharedFolder(try Dropbox.FilesRelocationErrorCantNestSharedFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_folder_into_itself") {
                    return .cantMoveFolderIntoItself(try Dropbox.FilesRelocationErrorCantMoveFolderIntoItself.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.FilesRelocationErrorTooManyFiles.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("duplicated_or_nested_paths") {
                    return .duplicatedOrNestedPaths(try Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("cant_transfer_ownership") { return .cantTransferOwnership(try Dropbox.FilesRelocationErrorCantTransferOwnership.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("insufficient_quota") { return .insufficientQuota(try Dropbox.FilesRelocationErrorInsufficientQuota.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("internal_error") { return .internalError(try Dropbox.FilesRelocationErrorInternalError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_shared_folder") { return .cantMoveSharedFolder(try Dropbox.FilesRelocationErrorCantMoveSharedFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_insufficient_quota") {
                    return .teamFolderInsufficientQuota(try Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_folder_insufficient_quota") {
                    return .memberFolderInsufficientQuota(try Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fromLookup(let value): try Dropbox.FilesRelocationErrorFromLookup.coder.json(value)
                case .fromWrite(let value): try Dropbox.FilesRelocationErrorFromWrite.coder.json(value)
                case .to(let value): try Dropbox.FilesRelocationErrorTo.coder.json(value)
                case .cantCopySharedFolder(let value): try Dropbox.FilesRelocationErrorCantCopySharedFolder.coder.json(value)
                case .cantNestSharedFolder(let value): try Dropbox.FilesRelocationErrorCantNestSharedFolder.coder.json(value)
                case .cantMoveFolderIntoItself(let value): try Dropbox.FilesRelocationErrorCantMoveFolderIntoItself.coder.json(value)
                case .tooManyFiles(let value): try Dropbox.FilesRelocationErrorTooManyFiles.coder.json(value)
                case .duplicatedOrNestedPaths(let value): try Dropbox.FilesRelocationErrorDuplicatedOrNestedPaths.coder.json(value)
                case .cantTransferOwnership(let value): try Dropbox.FilesRelocationErrorCantTransferOwnership.coder.json(value)
                case .insufficientQuota(let value): try Dropbox.FilesRelocationErrorInsufficientQuota.coder.json(value)
                case .internalError(let value): try Dropbox.FilesRelocationErrorInternalError.coder.json(value)
                case .cantMoveSharedFolder(let value): try Dropbox.FilesRelocationErrorCantMoveSharedFolder.coder.json(value)
                case .cantMoveIntoVault(let value): try Dropbox.FilesRelocationErrorCantMoveIntoVault.coder.json(value)
                case .cantMoveIntoFamily(let value): try Dropbox.FilesRelocationErrorCantMoveIntoFamily.coder.json(value)
                case .teamFolderInsufficientQuota(let value): try Dropbox.FilesRelocationErrorTeamFolderInsufficientQuota.coder.json(value)
                case .memberFolderInsufficientQuota(let value): try Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
