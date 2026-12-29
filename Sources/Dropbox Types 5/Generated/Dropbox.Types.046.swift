public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesThumbnailFormat: Hashable, Sendable, JSON.Coded {
        indirect case jpeg(Dropbox.FilesThumbnailFormatJpeg)
        indirect case png(Dropbox.FilesThumbnailFormatPng)
        indirect case webp(Dropbox.FilesThumbnailFormatWebp)
        case other(JSON)
    }
}

extension Dropbox.FilesThumbnailFormat {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("jpeg") { return .jpeg(try Dropbox.FilesThumbnailFormatJpeg.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("png") { return .png(try Dropbox.FilesThumbnailFormatPng.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("webp") { return .webp(try Dropbox.FilesThumbnailFormatWebp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jpeg(let value): try Dropbox.FilesThumbnailFormatJpeg.coder.json(value)
                case .png(let value): try Dropbox.FilesThumbnailFormatPng.coder.json(value)
                case .webp(let value): try Dropbox.FilesThumbnailFormatWebp.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
