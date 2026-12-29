import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberAddExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberAddExternalId.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberAddExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberAddExternalId.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberAddExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberAddExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAddExternalId = "member_add_external_id"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberAddName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberAddName.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberAddName
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberAddName.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberAddName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberAddName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAddName = "member_add_name"
    }
}
