import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackLinkCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails.Tag
        public var linkSettings: Dropbox.TeamLogLinkSettingsLogInfo

        public init(linkSettings: Dropbox.TeamLogLinkSettingsLogInfo) {
            self.linkSettings = linkSettings
            self.tag = .sendAndTrackLinkCreatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails.Tag, linkSettings: Dropbox.TeamLogLinkSettingsLogInfo) {
            self.tag = tag
            self.linkSettings = linkSettings
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkCreatedDetails = "send_and_track_link_created_details"
    }
}
