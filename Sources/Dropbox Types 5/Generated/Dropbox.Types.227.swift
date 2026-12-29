import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackLinkViewedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails.Tag
        public var linkSettings: Dropbox.TeamLogLinkSettingsLogInfo
        public var emailAddress: String?
        public var linkOwner: String?

        public init(linkSettings: Dropbox.TeamLogLinkSettingsLogInfo, emailAddress: String? = nil, linkOwner: String? = nil) {
            self.linkSettings = linkSettings
            self.emailAddress = emailAddress
            self.linkOwner = linkOwner
            self.tag = .sendAndTrackLinkViewedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails.Tag, linkSettings: Dropbox.TeamLogLinkSettingsLogInfo, emailAddress: String?, linkOwner: String?) {
            self.tag = tag
            self.linkSettings = linkSettings
            self.emailAddress = emailAddress
            self.linkOwner = linkOwner
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkViewedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkViewedDetails = "send_and_track_link_viewed_details"
    }
}
