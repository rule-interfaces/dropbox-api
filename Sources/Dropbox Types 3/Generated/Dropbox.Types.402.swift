import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashRemovedSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashRemovedSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashRemovedSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedSharedLinkToStack = "dash_removed_shared_link_to_stack"
    }
}
