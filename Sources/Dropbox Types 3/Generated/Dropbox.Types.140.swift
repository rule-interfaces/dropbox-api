import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgReplayFileSharedLinkModified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified.Tag

        public init() {
            self.tag = .replayFileSharedLinkModified
        }

        private init(tag: Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgReplayFileSharedLinkModified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileSharedLinkModified = "replay_file_shared_link_modified"
    }
}
