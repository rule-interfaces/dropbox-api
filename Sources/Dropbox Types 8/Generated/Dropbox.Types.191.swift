import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkCopyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkCopyDetails.Tag
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?

        public init(sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.sharedLinkOwner = sharedLinkOwner
            self.tag = .sharedLinkCopyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkCopyDetails.Tag, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?) {
            self.tag = tag
            self.sharedLinkOwner = sharedLinkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkCopyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkCopyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkCopyDetails = "shared_link_copy_details"
    }
}
