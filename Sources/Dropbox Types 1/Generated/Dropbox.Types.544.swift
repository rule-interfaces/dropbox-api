import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders.Tag

        public init() {
            self.tag = .memberAndTeamFolders
        }

        private init(tag: Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAndTeamFolders = "member_and_team_folders"
    }
}
