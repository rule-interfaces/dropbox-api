import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsRemoveMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsRemoveMembers
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsRemoveMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsRemoveMembers = "legal_holds_remove_members"
    }
}
