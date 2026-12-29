public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesWriteError: Hashable, Sendable, JSON.Coded {
        indirect case malformedPath(Dropbox.FilesWriteErrorMalformedPath)
        indirect case conflict(Dropbox.FilesWriteErrorConflict)
        indirect case noWritePermission(Dropbox.FilesWriteErrorNoWritePermission)
        indirect case insufficientSpace(Dropbox.FilesWriteErrorInsufficientSpace)
        indirect case disallowedName(Dropbox.FilesWriteErrorDisallowedName)
        indirect case teamFolder(Dropbox.FilesWriteErrorTeamFolder)
        indirect case operationSuppressed(Dropbox.FilesWriteErrorOperationSuppressed)
        indirect case tooManyWriteOperations(Dropbox.FilesWriteErrorTooManyWriteOperations)
        indirect case accessRestricted(Dropbox.FilesWriteErrorAccessRestricted)
        indirect case teamFolderInsufficientSpace(Dropbox.FilesWriteErrorTeamFolderInsufficientSpace)
        indirect case memberFolderInsufficientSpace(Dropbox.FilesWriteErrorMemberFolderInsufficientSpace)
        indirect case uploadTrafficLimitReached(Dropbox.FilesWriteErrorUploadTrafficLimitReached)
        case other(JSON)
    }
}

extension Dropbox.FilesWriteError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("conflict") { return .conflict(try Dropbox.FilesWriteErrorConflict.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("malformed_path") { return .malformedPath(try Dropbox.FilesWriteErrorMalformedPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("no_write_permission") { return .noWritePermission(try Dropbox.FilesWriteErrorNoWritePermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("insufficient_space") { return .insufficientSpace(try Dropbox.FilesWriteErrorInsufficientSpace.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disallowed_name") { return .disallowedName(try Dropbox.FilesWriteErrorDisallowedName.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder") { return .teamFolder(try Dropbox.FilesWriteErrorTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("operation_suppressed") { return .operationSuppressed(try Dropbox.FilesWriteErrorOperationSuppressed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_write_operations") { return .tooManyWriteOperations(try Dropbox.FilesWriteErrorTooManyWriteOperations.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("access_restricted") { return .accessRestricted(try Dropbox.FilesWriteErrorAccessRestricted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folder_insufficient_space") {
                    return .teamFolderInsufficientSpace(try Dropbox.FilesWriteErrorTeamFolderInsufficientSpace.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_folder_insufficient_space") {
                    return .memberFolderInsufficientSpace(try Dropbox.FilesWriteErrorMemberFolderInsufficientSpace.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("upload_traffic_limit_reached") {
                    return .uploadTrafficLimitReached(try Dropbox.FilesWriteErrorUploadTrafficLimitReached.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .malformedPath(let value): try Dropbox.FilesWriteErrorMalformedPath.coder.json(value)
                case .conflict(let value): try Dropbox.FilesWriteErrorConflict.coder.json(value)
                case .noWritePermission(let value): try Dropbox.FilesWriteErrorNoWritePermission.coder.json(value)
                case .insufficientSpace(let value): try Dropbox.FilesWriteErrorInsufficientSpace.coder.json(value)
                case .disallowedName(let value): try Dropbox.FilesWriteErrorDisallowedName.coder.json(value)
                case .teamFolder(let value): try Dropbox.FilesWriteErrorTeamFolder.coder.json(value)
                case .operationSuppressed(let value): try Dropbox.FilesWriteErrorOperationSuppressed.coder.json(value)
                case .tooManyWriteOperations(let value): try Dropbox.FilesWriteErrorTooManyWriteOperations.coder.json(value)
                case .accessRestricted(let value): try Dropbox.FilesWriteErrorAccessRestricted.coder.json(value)
                case .teamFolderInsufficientSpace(let value): try Dropbox.FilesWriteErrorTeamFolderInsufficientSpace.coder.json(value)
                case .memberFolderInsufficientSpace(let value): try Dropbox.FilesWriteErrorMemberFolderInsufficientSpace.coder.json(value)
                case .uploadTrafficLimitReached(let value): try Dropbox.FilesWriteErrorUploadTrafficLimitReached.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
