import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShmodelDisableDownloadsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails.Tag
        public var sharedLinkOwner: Dropbox.TeamLogUserLogInfo?

        public init(sharedLinkOwner: Dropbox.TeamLogUserLogInfo? = nil) {
            self.sharedLinkOwner = sharedLinkOwner
            self.tag = .shmodelDisableDownloadsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails.Tag, sharedLinkOwner: Dropbox.TeamLogUserLogInfo?) {
            self.tag = tag
            self.sharedLinkOwner = sharedLinkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShmodelDisableDownloadsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelDisableDownloadsDetails = "shmodel_disable_downloads_details"
    }
}
