import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayFileDownloadedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails.Tag

        public init() {
            self.tag = .replayFileDownloadedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayFileDownloadedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileDownloadedDetails = "replay_file_downloaded_details"
    }
}
