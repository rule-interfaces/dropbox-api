import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberChangeMembershipType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberChangeMembershipType.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberChangeMembershipType
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberChangeMembershipType.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberChangeMembershipType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberChangeMembershipType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberChangeMembershipType = "member_change_membership_type"
    }
}
