import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashExternalUserOpenedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack.Tag

        public init() {
            self.tag = .dashExternalUserOpenedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashExternalUserOpenedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashExternalUserOpenedStack = "dash_external_user_opened_stack"
    }
}
