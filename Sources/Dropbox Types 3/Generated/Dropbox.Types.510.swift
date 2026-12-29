import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberChangeName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberChangeName.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberChangeName
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberChangeName.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberChangeName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberChangeName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeName = "member_change_name"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberChangeResellerRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberChangeResellerRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberChangeResellerRole
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberChangeResellerRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberChangeResellerRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberChangeResellerRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeResellerRole = "member_change_reseller_role"
    }
}
