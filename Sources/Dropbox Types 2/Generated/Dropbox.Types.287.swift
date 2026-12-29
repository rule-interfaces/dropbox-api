import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsRemoveMembersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails.Tag
        public var legalHoldId: String
        public var name: String

        public init(legalHoldId: String, name: String) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.tag = .legalHoldsRemoveMembersDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails.Tag, legalHoldId: String, name: String) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsRemoveMembersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsRemoveMembersDetails = "legal_holds_remove_members_details"
    }
}
