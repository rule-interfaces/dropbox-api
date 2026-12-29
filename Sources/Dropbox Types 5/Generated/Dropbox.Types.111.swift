import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureDistinctMemberHome: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureDistinctMemberHome.Tag

        public init() {
            self.tag = .distinctMemberHome
        }

        private init(tag: Dropbox.UsersUserFeatureDistinctMemberHome.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.UsersUserFeatureDistinctMemberHome.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureDistinctMemberHome {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case distinctMemberHome = "distinct_member_home"
    }
}
