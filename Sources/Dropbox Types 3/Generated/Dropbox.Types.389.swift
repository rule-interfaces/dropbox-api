import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashCreatedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashCreatedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashCreatedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashCreatedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashCreatedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashCreatedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashCreatedStack = "dash_created_stack"
    }
}
