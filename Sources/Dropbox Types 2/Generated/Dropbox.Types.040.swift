import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashOpenedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashOpenedStack.Tag

        public init() {
            self.tag = .dashOpenedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashOpenedStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashOpenedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashOpenedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashOpenedStack = "dash_opened_stack"
    }
}
