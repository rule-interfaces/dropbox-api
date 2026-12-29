import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAssetLogInfoShowcaseDocument: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAssetLogInfoShowcaseDocument.Tag
        public var showcaseId: String
        public var showcaseTitle: String

        public init(showcaseId: String, showcaseTitle: String) {
            self.showcaseId = showcaseId
            self.showcaseTitle = showcaseTitle
            self.tag = .showcaseDocument
        }

        private init(tag: Dropbox.TeamLogAssetLogInfoShowcaseDocument.Tag, showcaseId: String, showcaseTitle: String) {
            self.tag = tag
            self.showcaseId = showcaseId
            self.showcaseTitle = showcaseTitle
        }
    }
}

extension Dropbox.TeamLogAssetLogInfoShowcaseDocument.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAssetLogInfoShowcaseDocument {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseDocument = "showcase_document"
    }
}
