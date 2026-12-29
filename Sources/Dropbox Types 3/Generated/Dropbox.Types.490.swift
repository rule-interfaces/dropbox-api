import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupAddExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupAddExternalId.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupAddExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupAddExternalId.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupAddExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupAddExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAddExternalId = "group_add_external_id"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupAddMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupAddMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupAddMember
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupAddMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupAddMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupAddMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAddMember = "group_add_member"
    }
}
