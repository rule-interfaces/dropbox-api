import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberChangeEmail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberChangeEmail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberChangeEmail
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberChangeEmail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberChangeEmail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberChangeEmail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeEmail = "member_change_email"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberChangeExternalId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberChangeExternalId.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberChangeExternalId
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberChangeExternalId.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberChangeExternalId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberChangeExternalId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeExternalId = "member_change_external_id"
    }
}
