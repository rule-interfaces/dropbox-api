import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackLinkDeletedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails.Tag
        public var sharedContentLink: String

        public init(sharedContentLink: String) {
            self.sharedContentLink = sharedContentLink
            self.tag = .sendAndTrackLinkDeletedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails.Tag, sharedContentLink: String) {
            self.tag = tag
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackLinkDeletedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackLinkDeletedDetails = "send_and_track_link_deleted_details"
    }
}
