import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLegalHoldsAddMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers.Tag

        public init() {
            self.tag = .legalHoldsAddMembers
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsAddMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsAddMembers = "legal_holds_add_members"
    }
}
