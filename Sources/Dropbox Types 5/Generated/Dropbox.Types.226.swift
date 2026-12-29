import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackLinkUpdatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails.Tag
        public var linkSettings: Dropbox.TeamLogLinkSettingsLogInfo
        public var previousLinkName: String?

        public init(linkSettings: Dropbox.TeamLogLinkSettingsLogInfo, previousLinkName: String? = nil) {
            self.linkSettings = linkSettings
            self.previousLinkName = previousLinkName
            self.tag = .sendAndTrackLinkUpdatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails.Tag, linkSettings: Dropbox.TeamLogLinkSettingsLogInfo, previousLinkName: String?) {
            self.tag = tag
            self.linkSettings = linkSettings
            self.previousLinkName = previousLinkName
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkUpdatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkUpdatedDetails = "send_and_track_link_updated_details"
    }
}
