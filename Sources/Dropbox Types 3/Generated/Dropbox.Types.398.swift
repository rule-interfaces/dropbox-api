import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashOpenedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashOpenedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashOpenedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashOpenedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashOpenedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashOpenedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashOpenedStack = "dash_opened_stack"
    }
}
