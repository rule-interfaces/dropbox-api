import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperPublishedLinkDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperPublishedLinkDisabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperPublishedLinkDisabled
        }

        private init(tag: Dropbox.TeamLogEventTypePaperPublishedLinkDisabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperPublishedLinkDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkDisabled = "paper_published_link_disabled"
    }
}
