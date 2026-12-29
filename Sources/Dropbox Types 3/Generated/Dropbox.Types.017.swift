import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayFileDownloaded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayFileDownloaded.Tag

        public init() {
            self.tag = .replayFileDownloaded
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayFileDownloaded.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayFileDownloaded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayFileDownloaded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileDownloaded = "replay_file_downloaded"
    }
}
