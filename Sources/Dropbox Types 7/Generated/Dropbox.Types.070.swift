import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureValueHasDistinctMemberHomes: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureValueHasDistinctMemberHomes.Tag
        public var hasDistinctMemberHomes: Dropbox.TeamHasDistinctMemberHomesValue

        public init(hasDistinctMemberHomes: Dropbox.TeamHasDistinctMemberHomesValue) {
            self.hasDistinctMemberHomes = hasDistinctMemberHomes
            self.tag = .hasDistinctMemberHomes
        }

        private init(tag: Dropbox.TeamFeatureValueHasDistinctMemberHomes.Tag, hasDistinctMemberHomes: Dropbox.TeamHasDistinctMemberHomesValue) {
            self.tag = tag
            self.hasDistinctMemberHomes = hasDistinctMemberHomes
        }
    }
}

extension Dropbox.TeamFeatureValueHasDistinctMemberHomes.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureValueHasDistinctMemberHomes {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasDistinctMemberHomes = "has_distinct_member_homes"
    }
}
