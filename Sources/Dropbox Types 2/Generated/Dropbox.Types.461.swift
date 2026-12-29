import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackFileUpdatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails.Tag

        public init() {
            self.tag = .sendAndTrackFileUpdatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackFileUpdatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileUpdatedDetails = "send_and_track_file_updated_details"
    }
}
