public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesThumbnailSize: Hashable, Sendable, JSON.Coded {
        indirect case w32h32(Dropbox.FilesThumbnailSizeW32h32)
        indirect case w64h64(Dropbox.FilesThumbnailSizeW64h64)
        indirect case w128h128(Dropbox.FilesThumbnailSizeW128h128)
        indirect case w256h256(Dropbox.FilesThumbnailSizeW256h256)
        indirect case w480h320(Dropbox.FilesThumbnailSizeW480h320)
        indirect case w640h480(Dropbox.FilesThumbnailSizeW640h480)
        indirect case w960h640(Dropbox.FilesThumbnailSizeW960h640)
        indirect case w1024h768(Dropbox.FilesThumbnailSizeW1024h768)
        indirect case w2048h1536(Dropbox.FilesThumbnailSizeW2048h1536)
        case other(JSON)
    }
}

extension Dropbox.FilesThumbnailSize {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("w32h32") { return .w32h32(try Dropbox.FilesThumbnailSizeW32h32.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w64h64") { return .w64h64(try Dropbox.FilesThumbnailSizeW64h64.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w128h128") { return .w128h128(try Dropbox.FilesThumbnailSizeW128h128.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w256h256") { return .w256h256(try Dropbox.FilesThumbnailSizeW256h256.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w480h320") { return .w480h320(try Dropbox.FilesThumbnailSizeW480h320.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w640h480") { return .w640h480(try Dropbox.FilesThumbnailSizeW640h480.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w960h640") { return .w960h640(try Dropbox.FilesThumbnailSizeW960h640.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w1024h768") { return .w1024h768(try Dropbox.FilesThumbnailSizeW1024h768.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("w2048h1536") { return .w2048h1536(try Dropbox.FilesThumbnailSizeW2048h1536.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .w32h32(let value): try Dropbox.FilesThumbnailSizeW32h32.coder.json(value)
                case .w64h64(let value): try Dropbox.FilesThumbnailSizeW64h64.coder.json(value)
                case .w128h128(let value): try Dropbox.FilesThumbnailSizeW128h128.coder.json(value)
                case .w256h256(let value): try Dropbox.FilesThumbnailSizeW256h256.coder.json(value)
                case .w480h320(let value): try Dropbox.FilesThumbnailSizeW480h320.coder.json(value)
                case .w640h480(let value): try Dropbox.FilesThumbnailSizeW640h480.coder.json(value)
                case .w960h640(let value): try Dropbox.FilesThumbnailSizeW960h640.coder.json(value)
                case .w1024h768(let value): try Dropbox.FilesThumbnailSizeW1024h768.coder.json(value)
                case .w2048h1536(let value): try Dropbox.FilesThumbnailSizeW2048h1536.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
