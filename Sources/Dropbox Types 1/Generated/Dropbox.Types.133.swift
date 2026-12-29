import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamAdminTierMemberOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAdminTierMemberOnly.Tag

        public init() {
            self.tag = .memberOnly
        }

        private init(tag: Dropbox.TeamAdminTierMemberOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamAdminTierMemberOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAdminTierMemberOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberOnly = "member_only"
    }
}
