import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkShareDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkShareDetails.Tag
        public var externalUsers: [Dropbox.TeamLogExternalUserLogInfo]?
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?

        public init(externalUsers: [Dropbox.TeamLogExternalUserLogInfo]? = nil, sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.externalUsers = externalUsers
            self.sharedLinkOwner = sharedLinkOwner
            self.tag = .sharedLinkShareDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkShareDetails.Tag, externalUsers: [Dropbox.TeamLogExternalUserLogInfo]?, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?) {
            self.tag = tag
            self.externalUsers = externalUsers
            self.sharedLinkOwner = sharedLinkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkShareDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkShareDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkShareDetails = "shared_link_share_details"
    }
}
