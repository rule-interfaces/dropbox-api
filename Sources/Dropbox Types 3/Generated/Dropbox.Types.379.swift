import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAddedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAddedLinkToStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAddedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAddedLinkToStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAddedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAddedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedLinkToStack = "dash_added_link_to_stack"
    }
}
