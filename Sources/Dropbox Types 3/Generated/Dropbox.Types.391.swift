import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashDeletedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashDeletedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashDeletedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashDeletedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashDeletedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashDeletedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashDeletedStack = "dash_deleted_stack"
    }
}
