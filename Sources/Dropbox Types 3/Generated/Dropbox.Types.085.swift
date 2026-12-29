import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperPublishedLinkCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate.Tag

        public init() {
            self.tag = .paperPublishedLinkCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperPublishedLinkCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkCreate = "paper_published_link_create"
    }
}
