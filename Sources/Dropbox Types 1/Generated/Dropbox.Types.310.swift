import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContextLogInfoOrganizationTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContextLogInfoOrganizationTeam.Tag
        public var displayName: String

        public init(displayName: String) {
            self.displayName = displayName
            self.tag = .organizationTeam
        }

        private init(tag: Dropbox.TeamLogContextLogInfoOrganizationTeam.Tag, displayName: String) {
            self.tag = tag
            self.displayName = displayName
        }
    }
}

extension Dropbox.TeamLogContextLogInfoOrganizationTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContextLogInfoOrganizationTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationTeam = "organization_team"
    }
}
