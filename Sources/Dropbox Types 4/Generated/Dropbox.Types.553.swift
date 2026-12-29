import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogStackCrossTeamAccessPolicyAllowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed.Tag

        public init() {
            self.tag = .allowed
        }

        private init(tag: Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicyAllowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowed
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogStackCrossTeamAccessPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogStackCrossTeamAccessPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogStackCrossTeamAccessPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
