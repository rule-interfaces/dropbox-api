public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharePathError: Hashable, Sendable, JSON.Coded {
        indirect case isFile(Dropbox.SharingSharePathErrorIsFile)
        indirect case insideSharedFolder(Dropbox.SharingSharePathErrorInsideSharedFolder)
        indirect case containsSharedFolder(Dropbox.SharingSharePathErrorContainsSharedFolder)
        indirect case containsAppFolder(Dropbox.SharingSharePathErrorContainsAppFolder)
        indirect case containsTeamFolder(Dropbox.SharingSharePathErrorContainsTeamFolder)
        indirect case isAppFolder(Dropbox.SharingSharePathErrorIsAppFolder)
        indirect case insideAppFolder(Dropbox.SharingSharePathErrorInsideAppFolder)
        indirect case isPublicFolder(Dropbox.SharingSharePathErrorIsPublicFolder)
        indirect case insidePublicFolder(Dropbox.SharingSharePathErrorInsidePublicFolder)
        indirect case alreadyShared(Dropbox.SharingSharePathErrorAlreadyShared)
        indirect case invalidPath(Dropbox.SharingSharePathErrorInvalidPath)
        indirect case isOsxPackage(Dropbox.SharingSharePathErrorIsOsxPackage)
        indirect case insideOsxPackage(Dropbox.SharingSharePathErrorInsideOsxPackage)
        indirect case isVault(Dropbox.SharingSharePathErrorIsVault)
        indirect case isVaultLocked(Dropbox.SharingSharePathErrorIsVaultLocked)
        indirect case isFamily(Dropbox.SharingSharePathErrorIsFamily)
        case other(JSON)
    }
}

extension Dropbox.SharingSharePathError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("already_shared") { return .alreadyShared(try Dropbox.SharingSharePathErrorAlreadyShared.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_file") { return .isFile(try Dropbox.SharingSharePathErrorIsFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inside_shared_folder") { return .insideSharedFolder(try Dropbox.SharingSharePathErrorInsideSharedFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("contains_shared_folder") { return .containsSharedFolder(try Dropbox.SharingSharePathErrorContainsSharedFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("contains_app_folder") { return .containsAppFolder(try Dropbox.SharingSharePathErrorContainsAppFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("contains_team_folder") { return .containsTeamFolder(try Dropbox.SharingSharePathErrorContainsTeamFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_app_folder") { return .isAppFolder(try Dropbox.SharingSharePathErrorIsAppFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inside_app_folder") { return .insideAppFolder(try Dropbox.SharingSharePathErrorInsideAppFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_public_folder") { return .isPublicFolder(try Dropbox.SharingSharePathErrorIsPublicFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inside_public_folder") { return .insidePublicFolder(try Dropbox.SharingSharePathErrorInsidePublicFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_path") { return .invalidPath(try Dropbox.SharingSharePathErrorInvalidPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_osx_package") { return .isOsxPackage(try Dropbox.SharingSharePathErrorIsOsxPackage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("inside_osx_package") { return .insideOsxPackage(try Dropbox.SharingSharePathErrorInsideOsxPackage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_vault") { return .isVault(try Dropbox.SharingSharePathErrorIsVault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_vault_locked") { return .isVaultLocked(try Dropbox.SharingSharePathErrorIsVaultLocked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("is_family") { return .isFamily(try Dropbox.SharingSharePathErrorIsFamily.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .isFile(let value): try Dropbox.SharingSharePathErrorIsFile.coder.json(value)
                case .insideSharedFolder(let value): try Dropbox.SharingSharePathErrorInsideSharedFolder.coder.json(value)
                case .containsSharedFolder(let value): try Dropbox.SharingSharePathErrorContainsSharedFolder.coder.json(value)
                case .containsAppFolder(let value): try Dropbox.SharingSharePathErrorContainsAppFolder.coder.json(value)
                case .containsTeamFolder(let value): try Dropbox.SharingSharePathErrorContainsTeamFolder.coder.json(value)
                case .isAppFolder(let value): try Dropbox.SharingSharePathErrorIsAppFolder.coder.json(value)
                case .insideAppFolder(let value): try Dropbox.SharingSharePathErrorInsideAppFolder.coder.json(value)
                case .isPublicFolder(let value): try Dropbox.SharingSharePathErrorIsPublicFolder.coder.json(value)
                case .insidePublicFolder(let value): try Dropbox.SharingSharePathErrorInsidePublicFolder.coder.json(value)
                case .alreadyShared(let value): try Dropbox.SharingSharePathErrorAlreadyShared.coder.json(value)
                case .invalidPath(let value): try Dropbox.SharingSharePathErrorInvalidPath.coder.json(value)
                case .isOsxPackage(let value): try Dropbox.SharingSharePathErrorIsOsxPackage.coder.json(value)
                case .insideOsxPackage(let value): try Dropbox.SharingSharePathErrorInsideOsxPackage.coder.json(value)
                case .isVault(let value): try Dropbox.SharingSharePathErrorIsVault.coder.json(value)
                case .isVaultLocked(let value): try Dropbox.SharingSharePathErrorIsVaultLocked.coder.json(value)
                case .isFamily(let value): try Dropbox.SharingSharePathErrorIsFamily.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
