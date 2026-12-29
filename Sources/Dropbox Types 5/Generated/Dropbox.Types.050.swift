public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesFileCategory: Hashable, Sendable, JSON.Coded {
        indirect case image(Dropbox.FilesFileCategoryImage)
        indirect case document(Dropbox.FilesFileCategoryDocument)
        indirect case pdf(Dropbox.FilesFileCategoryPdf)
        indirect case spreadsheet(Dropbox.FilesFileCategorySpreadsheet)
        indirect case presentation(Dropbox.FilesFileCategoryPresentation)
        indirect case audio(Dropbox.FilesFileCategoryAudio)
        indirect case video(Dropbox.FilesFileCategoryVideo)
        indirect case folder(Dropbox.FilesFileCategoryFolder)
        indirect case paper(Dropbox.FilesFileCategoryPaper)
        indirect case others(Dropbox.FilesFileCategoryOthers)
        case other(JSON)
    }
}

extension Dropbox.FilesFileCategory {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("image") { return .image(try Dropbox.FilesFileCategoryImage.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("document") { return .document(try Dropbox.FilesFileCategoryDocument.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("pdf") { return .pdf(try Dropbox.FilesFileCategoryPdf.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("spreadsheet") { return .spreadsheet(try Dropbox.FilesFileCategorySpreadsheet.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("presentation") { return .presentation(try Dropbox.FilesFileCategoryPresentation.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("audio") { return .audio(try Dropbox.FilesFileCategoryAudio.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("video") { return .video(try Dropbox.FilesFileCategoryVideo.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder") { return .folder(try Dropbox.FilesFileCategoryFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper") { return .paper(try Dropbox.FilesFileCategoryPaper.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("others") { return .others(try Dropbox.FilesFileCategoryOthers.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .image(let value): try Dropbox.FilesFileCategoryImage.coder.json(value)
                case .document(let value): try Dropbox.FilesFileCategoryDocument.coder.json(value)
                case .pdf(let value): try Dropbox.FilesFileCategoryPdf.coder.json(value)
                case .spreadsheet(let value): try Dropbox.FilesFileCategorySpreadsheet.coder.json(value)
                case .presentation(let value): try Dropbox.FilesFileCategoryPresentation.coder.json(value)
                case .audio(let value): try Dropbox.FilesFileCategoryAudio.coder.json(value)
                case .video(let value): try Dropbox.FilesFileCategoryVideo.coder.json(value)
                case .folder(let value): try Dropbox.FilesFileCategoryFolder.coder.json(value)
                case .paper(let value): try Dropbox.FilesFileCategoryPaper.coder.json(value)
                case .others(let value): try Dropbox.FilesFileCategoryOthers.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
