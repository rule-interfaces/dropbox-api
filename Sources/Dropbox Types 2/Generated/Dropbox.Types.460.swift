import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackFileRenamedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails.Tag
        public var previousValue: String?

        public init(previousValue: String? = nil) {
            self.previousValue = previousValue
            self.tag = .sendAndTrackFileRenamedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails.Tag, previousValue: String?) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackFileRenamedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackFileRenamedDetails = "send_and_track_file_renamed_details"
    }
}
