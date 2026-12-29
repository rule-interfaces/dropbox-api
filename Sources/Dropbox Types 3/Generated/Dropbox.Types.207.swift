import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkRemoveVisitor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor.Tag

        public init() {
            self.tag = .sharedLinkRemoveVisitor
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkRemoveVisitor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkRemoveVisitor = "shared_link_remove_visitor"
    }
}
