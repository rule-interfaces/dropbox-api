import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayFileSharedLinkModified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayFileSharedLinkModified.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayFileSharedLinkModified
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayFileSharedLinkModified.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayFileSharedLinkModified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayFileSharedLinkModified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileSharedLinkModified = "replay_file_shared_link_modified"
    }
}
