import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack.Tag

        public init() {
            self.tag = .dashChangedAudienceOfSharedLinkToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashChangedAudienceOfSharedLinkToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashChangedAudienceOfSharedLinkToStack = "dash_changed_audience_of_shared_link_to_stack"
    }
}
