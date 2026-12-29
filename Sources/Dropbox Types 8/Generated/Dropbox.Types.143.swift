public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogAssetLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case file(Dropbox.TeamLogAssetLogInfoFile)
        indirect case folder(Dropbox.TeamLogAssetLogInfoFolder)
        indirect case paperDocument(Dropbox.TeamLogAssetLogInfoPaperDocument)
        indirect case paperFolder(Dropbox.TeamLogAssetLogInfoPaperFolder)
        indirect case showcaseDocument(Dropbox.TeamLogAssetLogInfoShowcaseDocument)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAssetLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("paper_document") { return .paperDocument(try Dropbox.TeamLogAssetLogInfoPaperDocument.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper_folder") { return .paperFolder(try Dropbox.TeamLogAssetLogInfoPaperFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase_document") { return .showcaseDocument(try Dropbox.TeamLogAssetLogInfoShowcaseDocument.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file") { return .file(try Dropbox.TeamLogAssetLogInfoFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder") { return .folder(try Dropbox.TeamLogAssetLogInfoFolder.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .file(let value): try Dropbox.TeamLogAssetLogInfoFile.coder.json(value)
                case .folder(let value): try Dropbox.TeamLogAssetLogInfoFolder.coder.json(value)
                case .paperDocument(let value): try Dropbox.TeamLogAssetLogInfoPaperDocument.coder.json(value)
                case .paperFolder(let value): try Dropbox.TeamLogAssetLogInfoPaperFolder.coder.json(value)
                case .showcaseDocument(let value): try Dropbox.TeamLogAssetLogInfoShowcaseDocument.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
