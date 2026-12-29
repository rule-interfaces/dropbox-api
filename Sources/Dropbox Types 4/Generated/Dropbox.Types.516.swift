import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDefaultFolderPolicyEveryoneInTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam.Tag

        public init() {
            self.tag = .everyoneInTeam
        }

        private init(tag: Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDefaultFolderPolicyEveryoneInTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case everyoneInTeam = "everyone_in_team"
    }
}
