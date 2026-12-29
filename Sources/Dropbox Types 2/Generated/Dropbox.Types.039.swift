import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashOpenedSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack.Tag

        public init() {
            self.tag = .dashOpenedSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashOpenedSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashOpenedSharedLinkToStack = "dash_opened_shared_link_to_stack"
    }
}
