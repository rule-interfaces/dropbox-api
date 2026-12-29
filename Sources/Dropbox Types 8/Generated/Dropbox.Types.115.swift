public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchError: Hashable, Sendable, JSON.Coded {
        indirect case fromLookup(Dropbox.FilesRelocationBatchErrorFromLookup)
        indirect case fromWrite(Dropbox.FilesRelocationBatchErrorFromWrite)
        indirect case to(Dropbox.FilesRelocationBatchErrorTo)
        indirect case cantCopySharedFolder(Dropbox.FilesRelocationBatchErrorCantCopySharedFolder)
        indirect case cantNestSharedFolder(Dropbox.FilesRelocationBatchErrorCantNestSharedFolder)
        indirect case cantMoveFolderIntoItself(Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself)
        indirect case tooManyFiles(Dropbox.FilesRelocationBatchErrorTooManyFiles)
        indirect case duplicatedOrNestedPaths(Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths)
        indirect case cantTransferOwnership(Dropbox.FilesRelocationBatchErrorCantTransferOwnership)
        indirect case insufficientQuota(Dropbox.FilesRelocationBatchErrorInsufficientQuota)
        indirect case internalError(Dropbox.FilesRelocationBatchErrorInternalError)
        indirect case cantMoveSharedFolder(Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder)
        indirect case cantMoveIntoVault(Dropbox.FilesRelocationBatchErrorCantMoveIntoVault)
        indirect case cantMoveIntoFamily(Dropbox.FilesRelocationBatchErrorCantMoveIntoFamily)
        indirect case teamFolderInsufficientQuota(Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota)
        indirect case memberFolderInsufficientQuota(Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota)
        indirect case tooManyWriteOperations(Dropbox.FilesRelocationBatchErrorTooManyWriteOperations)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("from_lookup") { return .fromLookup(try Dropbox.FilesRelocationBatchErrorFromLookup.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("from_write") { return .fromWrite(try Dropbox.FilesRelocationBatchErrorFromWrite.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("to") { return .to(try Dropbox.FilesRelocationBatchErrorTo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_into_vault") { return .cantMoveIntoVault(try Dropbox.FilesRelocationBatchErrorCantMoveIntoVault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_into_family") { return .cantMoveIntoFamily(try Dropbox.FilesRelocationBatchErrorCantMoveIntoFamily.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_copy_shared_folder") {
                    return .cantCopySharedFolder(try Dropbox.FilesRelocationBatchErrorCantCopySharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("cant_nest_shared_folder") {
                    return .cantNestSharedFolder(try Dropbox.FilesRelocationBatchErrorCantNestSharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("cant_move_folder_into_itself") {
                    return .cantMoveFolderIntoItself(try Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("too_many_files") { return .tooManyFiles(try Dropbox.FilesRelocationBatchErrorTooManyFiles.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("duplicated_or_nested_paths") {
                    return .duplicatedOrNestedPaths(try Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("cant_transfer_ownership") {
                    return .cantTransferOwnership(try Dropbox.FilesRelocationBatchErrorCantTransferOwnership.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("insufficient_quota") { return .insufficientQuota(try Dropbox.FilesRelocationBatchErrorInsufficientQuota.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("internal_error") { return .internalError(try Dropbox.FilesRelocationBatchErrorInternalError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cant_move_shared_folder") {
                    return .cantMoveSharedFolder(try Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folder_insufficient_quota") {
                    return .teamFolderInsufficientQuota(try Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_folder_insufficient_quota") {
                    return .memberFolderInsufficientQuota(try Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("too_many_write_operations") {
                    return .tooManyWriteOperations(try Dropbox.FilesRelocationBatchErrorTooManyWriteOperations.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fromLookup(let value): try Dropbox.FilesRelocationBatchErrorFromLookup.coder.json(value)
                case .fromWrite(let value): try Dropbox.FilesRelocationBatchErrorFromWrite.coder.json(value)
                case .to(let value): try Dropbox.FilesRelocationBatchErrorTo.coder.json(value)
                case .cantCopySharedFolder(let value): try Dropbox.FilesRelocationBatchErrorCantCopySharedFolder.coder.json(value)
                case .cantNestSharedFolder(let value): try Dropbox.FilesRelocationBatchErrorCantNestSharedFolder.coder.json(value)
                case .cantMoveFolderIntoItself(let value): try Dropbox.FilesRelocationBatchErrorCantMoveFolderIntoItself.coder.json(value)
                case .tooManyFiles(let value): try Dropbox.FilesRelocationBatchErrorTooManyFiles.coder.json(value)
                case .duplicatedOrNestedPaths(let value): try Dropbox.FilesRelocationBatchErrorDuplicatedOrNestedPaths.coder.json(value)
                case .cantTransferOwnership(let value): try Dropbox.FilesRelocationBatchErrorCantTransferOwnership.coder.json(value)
                case .insufficientQuota(let value): try Dropbox.FilesRelocationBatchErrorInsufficientQuota.coder.json(value)
                case .internalError(let value): try Dropbox.FilesRelocationBatchErrorInternalError.coder.json(value)
                case .cantMoveSharedFolder(let value): try Dropbox.FilesRelocationBatchErrorCantMoveSharedFolder.coder.json(value)
                case .cantMoveIntoVault(let value): try Dropbox.FilesRelocationBatchErrorCantMoveIntoVault.coder.json(value)
                case .cantMoveIntoFamily(let value): try Dropbox.FilesRelocationBatchErrorCantMoveIntoFamily.coder.json(value)
                case .teamFolderInsufficientQuota(let value): try Dropbox.FilesRelocationBatchErrorTeamFolderInsufficientQuota.coder.json(value)
                case .memberFolderInsufficientQuota(let value): try Dropbox.FilesRelocationBatchErrorMemberFolderInsufficientQuota.coder.json(value)
                case .tooManyWriteOperations(let value): try Dropbox.FilesRelocationBatchErrorTooManyWriteOperations.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
