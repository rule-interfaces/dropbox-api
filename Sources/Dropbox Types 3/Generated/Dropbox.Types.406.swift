import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashUnarchivedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashUnarchivedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashUnarchivedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashUnarchivedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashUnarchivedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashUnarchivedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashUnarchivedStack = "dash_unarchived_stack"
    }
}
