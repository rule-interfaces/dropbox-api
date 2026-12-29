public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperExportFormat: Hashable, Sendable, JSON.Coded {
        indirect case html(Dropbox.PaperExportFormatHtml)
        indirect case markdown(Dropbox.PaperExportFormatMarkdown)
        indirect case json(Dropbox.PaperExportFormatJson)
        case other(JSON)
    }
}

extension Dropbox.PaperExportFormat {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("html") { return .html(try Dropbox.PaperExportFormatHtml.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("markdown") { return .markdown(try Dropbox.PaperExportFormatMarkdown.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("json") { return .json(try Dropbox.PaperExportFormatJson.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .html(let value): try Dropbox.PaperExportFormatHtml.coder.json(value)
                case .markdown(let value): try Dropbox.PaperExportFormatMarkdown.coder.json(value)
                case .json(let value): try Dropbox.PaperExportFormatJson.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
