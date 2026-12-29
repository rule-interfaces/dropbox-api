public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesThumbnailError: Hashable, Sendable, JSON.Coded {
        indirect case path(Dropbox.FilesThumbnailErrorPath)
        indirect case unsupportedExtension(Dropbox.FilesThumbnailErrorUnsupportedExtension)
        indirect case unsupportedImage(Dropbox.FilesThumbnailErrorUnsupportedImage)
        indirect case encryptedContent(Dropbox.FilesThumbnailErrorEncryptedContent)
        indirect case conversionError(Dropbox.FilesThumbnailErrorConversionError)
        case other(JSON)
    }
}

extension Dropbox.FilesThumbnailError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilesThumbnailErrorPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unsupported_extension") { return .unsupportedExtension(try Dropbox.FilesThumbnailErrorUnsupportedExtension.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unsupported_image") { return .unsupportedImage(try Dropbox.FilesThumbnailErrorUnsupportedImage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("encrypted_content") { return .encryptedContent(try Dropbox.FilesThumbnailErrorEncryptedContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("conversion_error") { return .conversionError(try Dropbox.FilesThumbnailErrorConversionError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .path(let value): try Dropbox.FilesThumbnailErrorPath.coder.json(value)
                case .unsupportedExtension(let value): try Dropbox.FilesThumbnailErrorUnsupportedExtension.coder.json(value)
                case .unsupportedImage(let value): try Dropbox.FilesThumbnailErrorUnsupportedImage.coder.json(value)
                case .encryptedContent(let value): try Dropbox.FilesThumbnailErrorEncryptedContent.coder.json(value)
                case .conversionError(let value): try Dropbox.FilesThumbnailErrorConversionError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
