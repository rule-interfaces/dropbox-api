public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSearchMatchTypeV2: Hashable, Sendable, JSON.Coded {
        indirect case filename(Dropbox.FilesSearchMatchTypeV2Filename)
        indirect case fileContent(Dropbox.FilesSearchMatchTypeV2FileContent)
        indirect case filenameAndContent(Dropbox.FilesSearchMatchTypeV2FilenameAndContent)
        indirect case imageContent(Dropbox.FilesSearchMatchTypeV2ImageContent)
        indirect case metadata(Dropbox.FilesSearchMatchTypeV2Metadata)
        case other(JSON)
    }
}

extension Dropbox.FilesSearchMatchTypeV2 {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("filename") { return .filename(try Dropbox.FilesSearchMatchTypeV2Filename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_content") { return .fileContent(try Dropbox.FilesSearchMatchTypeV2FileContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("filename_and_content") { return .filenameAndContent(try Dropbox.FilesSearchMatchTypeV2FilenameAndContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("image_content") { return .imageContent(try Dropbox.FilesSearchMatchTypeV2ImageContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("metadata") { return .metadata(try Dropbox.FilesSearchMatchTypeV2Metadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filename(let value): try Dropbox.FilesSearchMatchTypeV2Filename.coder.json(value)
                case .fileContent(let value): try Dropbox.FilesSearchMatchTypeV2FileContent.coder.json(value)
                case .filenameAndContent(let value): try Dropbox.FilesSearchMatchTypeV2FilenameAndContent.coder.json(value)
                case .imageContent(let value): try Dropbox.FilesSearchMatchTypeV2ImageContent.coder.json(value)
                case .metadata(let value): try Dropbox.FilesSearchMatchTypeV2Metadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
