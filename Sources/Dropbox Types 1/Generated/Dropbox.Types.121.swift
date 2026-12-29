import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamGroupSelectorGroupExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupSelectorGroupExternalId.Tag
        public var groupExternalId: String?

        public init(groupExternalId: String? = nil) {
            self.groupExternalId = groupExternalId
            self.tag = .groupExternalId
        }

        private init(tag: Dropbox.TeamGroupSelectorGroupExternalId.Tag, groupExternalId: String?) {
            self.tag = tag
            self.groupExternalId = groupExternalId
        }
    }
}

extension Dropbox.TeamGroupSelectorGroupExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupSelectorGroupExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupExternalId = "group_external_id"
    }
}
