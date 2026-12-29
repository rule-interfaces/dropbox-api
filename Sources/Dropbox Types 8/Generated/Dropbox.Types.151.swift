import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersUserFeatureValueDistinctMemberHome: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersUserFeatureValueDistinctMemberHome.Tag
        public var distinctMemberHome: Dropbox.UsersDistinctMemberHomeValue

        public init(distinctMemberHome: Dropbox.UsersDistinctMemberHomeValue) {
            self.distinctMemberHome = distinctMemberHome
            self.tag = .distinctMemberHome
        }

        private init(tag: Dropbox.UsersUserFeatureValueDistinctMemberHome.Tag, distinctMemberHome: Dropbox.UsersDistinctMemberHomeValue) {
            self.tag = tag
            self.distinctMemberHome = distinctMemberHome
        }
    }
}

extension Dropbox.UsersUserFeatureValueDistinctMemberHome.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersUserFeatureValueDistinctMemberHome {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case distinctMemberHome = "distinct_member_home"
    }
}
