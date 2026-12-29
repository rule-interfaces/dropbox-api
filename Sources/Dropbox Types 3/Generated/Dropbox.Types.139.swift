import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayFileSharedLinkCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated.Tag

        public init() {
            self.tag = .replayFileSharedLinkCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayFileSharedLinkCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileSharedLinkCreated = "replay_file_shared_link_created"
    }
}
