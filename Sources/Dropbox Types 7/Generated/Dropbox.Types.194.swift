import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplayFileSharedLinkModifiedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails.Tag
        public var access: Dropbox.TeamLogReplayLinkAccess?
        public var isWatermarked: Bool?

        public init(access: Dropbox.TeamLogReplayLinkAccess? = nil, isWatermarked: Bool? = nil) {
            self.access = access
            self.isWatermarked = isWatermarked
            self.tag = .replayFileSharedLinkModifiedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails.Tag, access: Dropbox.TeamLogReplayLinkAccess?, isWatermarked: Bool?) {
            self.tag = tag
            self.access = access
            self.isWatermarked = isWatermarked
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplayFileSharedLinkModifiedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replayFileSharedLinkModifiedDetails = "replay_file_shared_link_modified_details"
    }
}
