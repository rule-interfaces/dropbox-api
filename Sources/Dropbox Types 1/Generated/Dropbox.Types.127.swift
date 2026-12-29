import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupsSelectorGroupIds: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamGroupsSelectorGroupIds.Tag
        public var groupIds: [String]

        public init(groupIds: [String]) {
            self.groupIds = groupIds
            self.tag = .groupIds
        }

        private init(tag: Dropbox.TeamGroupsSelectorGroupIds.Tag, groupIds: [String]) {
            self.tag = tag
            self.groupIds = groupIds
        }
    }
}

extension Dropbox.TeamGroupsSelectorGroupIds.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamGroupsSelectorGroupIds {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupIds = "group_ids"
    }
}
