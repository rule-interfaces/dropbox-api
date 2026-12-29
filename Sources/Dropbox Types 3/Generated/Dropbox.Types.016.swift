import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayFileDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayFileDelete.Tag

        public init() {
            self.tag = .replayFileDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayFileDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayFileDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayFileDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileDelete = "replay_file_delete"
    }
}
