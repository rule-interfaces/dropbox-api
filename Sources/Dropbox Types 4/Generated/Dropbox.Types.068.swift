import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperPublishedLinkCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperPublishedLinkCreate.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperPublishedLinkCreate
        }

        private init(tag: Dropbox.TeamLogEventTypePaperPublishedLinkCreate.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkCreate = "paper_published_link_create"
    }
}
