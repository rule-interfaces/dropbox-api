import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashRemovedSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack.Tag

        public init() {
            self.tag = .dashRemovedSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashRemovedSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedSharedLinkToStack = "dash_removed_shared_link_to_stack"
    }
}
