import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashSharedLinkToStack.Tag

        public init() {
            self.tag = .dashSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashSharedLinkToStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashSharedLinkToStack = "dash_shared_link_to_stack"
    }
}
