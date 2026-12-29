import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkRemoveVisitorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails.Tag

        public init() {
            self.tag = .sharedLinkRemoveVisitorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkRemoveVisitorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkRemoveVisitorDetails = "shared_link_remove_visitor_details"
    }
}
