import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayFileSharedLinkCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails.Tag
        public var access: Dropbox.TeamLogReplayLinkAccess?
        public var isWatermarked: Bool?

        public init(access: Dropbox.TeamLogReplayLinkAccess? = nil, isWatermarked: Bool? = nil) {
            self.access = access
            self.isWatermarked = isWatermarked
            self.tag = .replayFileSharedLinkCreatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails.Tag, access: Dropbox.TeamLogReplayLinkAccess?, isWatermarked: Bool?) {
            self.tag = tag
            self.access = access
            self.isWatermarked = isWatermarked
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayFileSharedLinkCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileSharedLinkCreatedDetails = "replay_file_shared_link_created_details"
    }
}
