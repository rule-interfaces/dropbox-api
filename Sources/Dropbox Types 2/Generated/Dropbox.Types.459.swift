import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackFileAddedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails.Tag

        public init() {
            self.tag = .sendAndTrackFileAddedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackFileAddedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileAddedDetails = "send_and_track_file_added_details"
    }
}
