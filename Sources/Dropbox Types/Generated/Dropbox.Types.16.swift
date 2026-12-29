public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileMemberActionResult: Hashable, Sendable, JSON.Coded {
        public var member: Dropbox.SharingMemberSelector
        public var result: Dropbox.SharingFileMemberActionIndividualResult
        public var invitationSignature: [String]?
        public var sckeySha1: String?

        public init(member: Dropbox.SharingMemberSelector, result: Dropbox.SharingFileMemberActionIndividualResult, invitationSignature: [String]? = nil, sckeySha1: String? = nil) {
            self.member = member
            self.result = result
            self.invitationSignature = invitationSignature
            self.sckeySha1 = sckeySha1
        }
    }
}
