import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberPolicyTeamAndApproved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberPolicyTeamAndApproved.Tag

        public init() {
            self.tag = .teamAndApproved
        }

        private init(tag: Dropbox.SharingMemberPolicyTeamAndApproved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberPolicyTeamAndApproved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberPolicyTeamAndApproved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndApproved = "team_and_approved"
    }
}
