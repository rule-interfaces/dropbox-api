import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkChangeVisibilityDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails.Tag
        public var newValue: Dropbox.TeamLogSharedLinkVisibility
        public var isConsolidationAction: Bool?
        public var previousValue: Dropbox.TeamLogSharedLinkVisibility?

        public init(newValue: Dropbox.TeamLogSharedLinkVisibility, isConsolidationAction: Bool? = nil, previousValue: Dropbox.TeamLogSharedLinkVisibility? = nil) {
            self.newValue = newValue
            self.isConsolidationAction = isConsolidationAction
            self.previousValue = previousValue
            self.tag = .sharedLinkChangeVisibilityDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails.Tag,
            newValue: Dropbox.TeamLogSharedLinkVisibility,
            isConsolidationAction: Bool?,
            previousValue: Dropbox.TeamLogSharedLinkVisibility?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.isConsolidationAction = isConsolidationAction
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkChangeVisibilityDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkChangeVisibilityDetails = "shared_link_change_visibility_details"
    }
}
