import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogStackCrossTeamAccessPolicyDisallowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed.Tag

        public init() {
            self.tag = .disallowed
        }

        private init(tag: Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogStackCrossTeamAccessPolicyDisallowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disallowed
    }
}
