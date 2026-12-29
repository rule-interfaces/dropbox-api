import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamMemberStorageRequestPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
