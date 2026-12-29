import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperPublishedLinkView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperPublishedLinkView.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperPublishedLinkView
        }

        private init(tag: Dropbox.TeamLogEventTypePaperPublishedLinkView.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkView = "paper_published_link_view"
    }
}
