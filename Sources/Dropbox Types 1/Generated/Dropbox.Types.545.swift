import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogClassificationPolicyEnumWrapperTeamFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders.Tag

        public init() {
            self.tag = .teamFolders
        }

        private init(tag: Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolders = "team_folders"
    }
}
