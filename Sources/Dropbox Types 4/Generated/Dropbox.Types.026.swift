import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProductAssignedToMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProductAssignedToMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .productAssignedToMember
        }

        private init(tag: Dropbox.TeamLogEventTypeProductAssignedToMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProductAssignedToMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProductAssignedToMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAssignedToMember = "product_assigned_to_member"
    }
}
