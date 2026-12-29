import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkDownloadDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails.Tag
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?

        public init(sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.sharedLinkOwner = sharedLinkOwner
            self.tag = .sharedLinkDownloadDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails.Tag, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?) {
            self.tag = tag
            self.sharedLinkOwner = sharedLinkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkDownloadDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkDownloadDetails = "shared_link_download_details"
    }
}
