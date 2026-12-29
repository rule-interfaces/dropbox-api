import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProductAssignedToMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProductAssignedToMember.Tag

        public init() {
            self.tag = .productAssignedToMember
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProductAssignedToMember.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProductAssignedToMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProductAssignedToMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case productAssignedToMember = "product_assigned_to_member"
    }
}
