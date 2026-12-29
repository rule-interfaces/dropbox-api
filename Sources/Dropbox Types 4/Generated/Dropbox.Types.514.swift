import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperMemberPolicyOnlyTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperMemberPolicyOnlyTeam.Tag

        public init() {
            self.tag = .onlyTeam
        }

        private init(tag: Dropbox.TeamLogPaperMemberPolicyOnlyTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperMemberPolicyOnlyTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperMemberPolicyOnlyTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onlyTeam = "only_team"
    }
}
