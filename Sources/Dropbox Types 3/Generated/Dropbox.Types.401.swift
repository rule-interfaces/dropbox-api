import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashRemovedLinkFromStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashRemovedLinkFromStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashRemovedLinkFromStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashRemovedLinkFromStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashRemovedLinkFromStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashRemovedLinkFromStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedLinkFromStack = "dash_removed_link_from_stack"
    }
}
