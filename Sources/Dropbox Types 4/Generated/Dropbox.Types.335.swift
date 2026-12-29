import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogParticipantLogInfoGroup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogParticipantLogInfoGroup.Tag
        public var displayName: String
        public var externalId: String?
        public var groupId: String?

        public init(displayName: String, externalId: String? = nil, groupId: String? = nil) {
            self.displayName = displayName
            self.externalId = externalId
            self.groupId = groupId
            self.tag = .group
        }

        private init(tag: Dropbox.TeamLogParticipantLogInfoGroup.Tag, displayName: String, externalId: String?, groupId: String?) {
            self.tag = tag
            self.displayName = displayName
            self.externalId = externalId
            self.groupId = groupId
        }
    }
}

extension Dropbox.TeamLogParticipantLogInfoGroup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogParticipantLogInfoGroup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}
