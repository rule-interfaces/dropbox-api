import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamGroupSelectorGroupId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupSelectorGroupId.Tag
        public var groupId: String?

        public init(groupId: String? = nil) {
            self.groupId = groupId
            self.tag = .groupId
        }

        private init(tag: Dropbox.TeamGroupSelectorGroupId.Tag, groupId: String?) {
            self.tag = tag
            self.groupId = groupId
        }
    }
}

extension Dropbox.TeamGroupSelectorGroupId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupSelectorGroupId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupId = "group_id"
    }
}
