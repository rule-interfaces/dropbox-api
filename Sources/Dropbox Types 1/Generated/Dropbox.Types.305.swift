import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAssetLogInfoPaperDocument: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAssetLogInfoPaperDocument.Tag
        public var docId: String
        public var docTitle: String

        public init(docId: String, docTitle: String) {
            self.docId = docId
            self.docTitle = docTitle
            self.tag = .paperDocument
        }

        private init(tag: Dropbox.TeamLogAssetLogInfoPaperDocument.Tag, docId: String, docTitle: String) {
            self.tag = tag
            self.docId = docId
            self.docTitle = docTitle
        }
    }
}

extension Dropbox.TeamLogAssetLogInfoPaperDocument.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAssetLogInfoPaperDocument {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocument = "paper_document"
    }
}
