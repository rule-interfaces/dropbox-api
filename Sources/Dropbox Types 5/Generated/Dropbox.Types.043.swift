public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesImportFormat: Hashable, Sendable, JSON.Coded {
        indirect case html(Dropbox.FilesImportFormatHtml)
        indirect case markdown(Dropbox.FilesImportFormatMarkdown)
        indirect case plainText(Dropbox.FilesImportFormatPlainText)
        case other(JSON)
    }
}

extension Dropbox.FilesImportFormat {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("html") { return .html(try Dropbox.FilesImportFormatHtml.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("markdown") { return .markdown(try Dropbox.FilesImportFormatMarkdown.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("plain_text") { return .plainText(try Dropbox.FilesImportFormatPlainText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .html(let value): try Dropbox.FilesImportFormatHtml.coder.json(value)
                case .markdown(let value): try Dropbox.FilesImportFormatMarkdown.coder.json(value)
                case .plainText(let value): try Dropbox.FilesImportFormatPlainText.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
