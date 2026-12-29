import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkRemoveVisitor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkRemoveVisitor
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkRemoveVisitor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkRemoveVisitor = "shared_link_remove_visitor"
    }
}
