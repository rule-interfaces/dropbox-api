import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeReplayFileSharedLinkCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .replayFileSharedLinkCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeReplayFileSharedLinkCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileSharedLinkCreated = "replay_file_shared_link_created"
    }
}
