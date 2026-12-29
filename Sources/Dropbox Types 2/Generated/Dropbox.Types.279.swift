import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsAddMembersDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails.Tag
        public var legalHoldId: String
        public var name: String

        public init(legalHoldId: String, name: String) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.tag = .legalHoldsAddMembersDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails.Tag, legalHoldId: String, name: String) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsAddMembersDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsAddMembersDetails = "legal_holds_add_members_details"
    }
}
