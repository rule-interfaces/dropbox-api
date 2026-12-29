import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupsSelectorGroupExternalIds: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupsSelectorGroupExternalIds.Tag
        public var groupExternalIds: [String]

        public init(groupExternalIds: [String]) {
            self.groupExternalIds = groupExternalIds
            self.tag = .groupExternalIds
        }

        private init(tag: Dropbox.TeamGroupsSelectorGroupExternalIds.Tag, groupExternalIds: [String]) {
            self.tag = tag
            self.groupExternalIds = groupExternalIds
        }
    }
}

extension Dropbox.TeamGroupsSelectorGroupExternalIds.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupsSelectorGroupExternalIds {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupExternalIds = "group_external_ids"
    }
}
