import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkView.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkView
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkView.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkView = "shared_link_view"
    }
}
