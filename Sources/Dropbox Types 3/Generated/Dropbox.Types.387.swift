import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashClonedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashClonedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashClonedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashClonedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashClonedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashClonedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashClonedStack = "dash_cloned_stack"
    }
}
