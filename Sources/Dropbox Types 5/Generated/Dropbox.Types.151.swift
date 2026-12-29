public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharingFileAccessError: Hashable, Sendable, JSON.Coded {
        indirect case noPermission(Dropbox.SharingSharingFileAccessErrorNoPermission)
        indirect case invalidFile(Dropbox.SharingSharingFileAccessErrorInvalidFile)
        indirect case isFolder(Dropbox.SharingSharingFileAccessErrorIsFolder)
        indirect case insidePublicFolder(Dropbox.SharingSharingFileAccessErrorInsidePublicFolder)
        indirect case insideOsxPackage(Dropbox.SharingSharingFileAccessErrorInsideOsxPackage)
        case other(JSON)
    }
}

extension Dropbox.SharingSharingFileAccessError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("no_permission") { return .noPermission(try Dropbox.SharingSharingFileAccessErrorNoPermission.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_file") { return .invalidFile(try Dropbox.SharingSharingFileAccessErrorInvalidFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_folder") { return .isFolder(try Dropbox.SharingSharingFileAccessErrorIsFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inside_public_folder") { return .insidePublicFolder(try Dropbox.SharingSharingFileAccessErrorInsidePublicFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inside_osx_package") { return .insideOsxPackage(try Dropbox.SharingSharingFileAccessErrorInsideOsxPackage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noPermission(let value): try Dropbox.SharingSharingFileAccessErrorNoPermission.coder.json(value)
                case .invalidFile(let value): try Dropbox.SharingSharingFileAccessErrorInvalidFile.coder.json(value)
                case .isFolder(let value): try Dropbox.SharingSharingFileAccessErrorIsFolder.coder.json(value)
                case .insidePublicFolder(let value): try Dropbox.SharingSharingFileAccessErrorInsidePublicFolder.coder.json(value)
                case .insideOsxPackage(let value): try Dropbox.SharingSharingFileAccessErrorInsideOsxPackage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
