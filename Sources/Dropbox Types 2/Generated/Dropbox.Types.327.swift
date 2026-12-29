import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayFileDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayFileDeleteDetails.Tag

        public init() {
            self.tag = .replayFileDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayFileDeleteDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayFileDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayFileDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileDeleteDetails = "replay_file_delete_details"
    }
}
