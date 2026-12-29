import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashRenamedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashRenamedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashRenamedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashRenamedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashRenamedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashRenamedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRenamedStack = "dash_renamed_stack"
    }
}
