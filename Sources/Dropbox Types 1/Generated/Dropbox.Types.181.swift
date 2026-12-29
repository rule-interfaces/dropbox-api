import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultSharingOutsideTeamDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled.Tag

        public init() {
            self.tag = .sharingOutsideTeamDisabled
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultSharingOutsideTeamDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingOutsideTeamDisabled = "sharing_outside_team_disabled"
    }
}
