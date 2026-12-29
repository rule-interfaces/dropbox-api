import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashOpenedSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashOpenedSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashOpenedSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashOpenedSharedLinkToStack = "dash_opened_shared_link_to_stack"
    }
}
