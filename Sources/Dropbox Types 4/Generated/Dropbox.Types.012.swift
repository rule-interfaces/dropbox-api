import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayFileDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayFileDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayFileDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayFileDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayFileDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayFileDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileDelete = "replay_file_delete"
    }
}
