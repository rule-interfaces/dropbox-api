import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin.Tag

        public init() {
            self.tag = .multiInstanceAdmin
        }

        private init(tag: Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedNonTeamMemberTypeMultiInstanceAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiInstanceAdmin = "multi_instance_admin"
    }
}
