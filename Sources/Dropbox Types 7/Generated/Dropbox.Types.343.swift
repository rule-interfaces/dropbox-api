public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPaperDownloadFormat: Hashable, Sendable, JSON.Coded {
        indirect case docx(Dropbox.TeamLogPaperDownloadFormatDocx)
        indirect case html(Dropbox.TeamLogPaperDownloadFormatHtml)
        indirect case markdown(Dropbox.TeamLogPaperDownloadFormatMarkdown)
        indirect case pdf(Dropbox.TeamLogPaperDownloadFormatPdf)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPaperDownloadFormat {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("docx") { return .docx(try Dropbox.TeamLogPaperDownloadFormatDocx.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("html") { return .html(try Dropbox.TeamLogPaperDownloadFormatHtml.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("markdown") { return .markdown(try Dropbox.TeamLogPaperDownloadFormatMarkdown.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("pdf") { return .pdf(try Dropbox.TeamLogPaperDownloadFormatPdf.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .docx(let value): try Dropbox.TeamLogPaperDownloadFormatDocx.coder.json(value)
                case .html(let value): try Dropbox.TeamLogPaperDownloadFormatHtml.coder.json(value)
                case .markdown(let value): try Dropbox.TeamLogPaperDownloadFormatMarkdown.coder.json(value)
                case .pdf(let value): try Dropbox.TeamLogPaperDownloadFormatPdf.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
