import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashChangedAudienceOfSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashChangedAudienceOfSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashChangedAudienceOfSharedLinkToStack = "dash_changed_audience_of_shared_link_to_stack"
    }
}
