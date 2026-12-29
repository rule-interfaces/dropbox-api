import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShmodelEnableDownloadsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails.Tag
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?

        public init(sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.sharedLinkOwner = sharedLinkOwner
            self.tag = .shmodelEnableDownloadsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails.Tag, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?) {
            self.tag = tag
            self.sharedLinkOwner = sharedLinkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShmodelEnableDownloadsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelEnableDownloadsDetails = "shmodel_enable_downloads_details"
    }
}
