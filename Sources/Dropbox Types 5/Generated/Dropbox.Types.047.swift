public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesThumbnailMode: Hashable, Sendable, JSON.Coded {
        indirect case strict(Dropbox.FilesThumbnailModeStrict)
        indirect case bestfit(Dropbox.FilesThumbnailModeBestfit)
        indirect case fitoneBestfit(Dropbox.FilesThumbnailModeFitoneBestfit)
        indirect case original(Dropbox.FilesThumbnailModeOriginal)
        case other(JSON)
    }
}

extension Dropbox.FilesThumbnailMode {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("strict") { return .strict(try Dropbox.FilesThumbnailModeStrict.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("bestfit") { return .bestfit(try Dropbox.FilesThumbnailModeBestfit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("fitone_bestfit") { return .fitoneBestfit(try Dropbox.FilesThumbnailModeFitoneBestfit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("original") { return .original(try Dropbox.FilesThumbnailModeOriginal.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .strict(let value): try Dropbox.FilesThumbnailModeStrict.coder.json(value)
                case .bestfit(let value): try Dropbox.FilesThumbnailModeBestfit.coder.json(value)
                case .fitoneBestfit(let value): try Dropbox.FilesThumbnailModeFitoneBestfit.coder.json(value)
                case .original(let value): try Dropbox.FilesThumbnailModeOriginal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
