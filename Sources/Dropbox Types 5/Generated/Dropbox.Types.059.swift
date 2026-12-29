public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperImportFormat: Hashable, Sendable, JSON.Coded {
        indirect case html(Dropbox.PaperImportFormatHtml)
        indirect case markdown(Dropbox.PaperImportFormatMarkdown)
        indirect case plainText(Dropbox.PaperImportFormatPlainText)
        case other(JSON)
    }
}

extension Dropbox.PaperImportFormat {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("html") { return .html(try Dropbox.PaperImportFormatHtml.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("markdown") { return .markdown(try Dropbox.PaperImportFormatMarkdown.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("plain_text") { return .plainText(try Dropbox.PaperImportFormatPlainText.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .html(let value): try Dropbox.PaperImportFormatHtml.coder.json(value)
                case .markdown(let value): try Dropbox.PaperImportFormatMarkdown.coder.json(value)
                case .plainText(let value): try Dropbox.PaperImportFormatPlainText.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
