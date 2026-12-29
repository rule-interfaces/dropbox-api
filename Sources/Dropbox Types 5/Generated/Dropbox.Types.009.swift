public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSearchMode: Hashable, Sendable, JSON.Coded {
        indirect case filename(Dropbox.FilesSearchModeFilename)
        indirect case filenameAndContent(Dropbox.FilesSearchModeFilenameAndContent)
        indirect case deletedFilename(Dropbox.FilesSearchModeDeletedFilename)
        case other(JSON)
    }
}

extension Dropbox.FilesSearchMode {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("filename") { return .filename(try Dropbox.FilesSearchModeFilename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("filename_and_content") { return .filenameAndContent(try Dropbox.FilesSearchModeFilenameAndContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("deleted_filename") { return .deletedFilename(try Dropbox.FilesSearchModeDeletedFilename.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filename(let value): try Dropbox.FilesSearchModeFilename.coder.json(value)
                case .filenameAndContent(let value): try Dropbox.FilesSearchModeFilenameAndContent.coder.json(value)
                case .deletedFilename(let value): try Dropbox.FilesSearchModeDeletedFilename.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
