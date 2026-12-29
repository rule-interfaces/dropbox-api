import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsAddMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsAddMembers.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsAddMembers
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsAddMembers.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsAddMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsAddMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsAddMembers = "legal_holds_add_members"
    }
}
