import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHasDistinctMemberHomesValueHasDistinctMemberHomes: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes.Tag
        public var hasDistinctMemberHomes: Bool?

        public init(hasDistinctMemberHomes: Bool? = nil) {
            self.hasDistinctMemberHomes = hasDistinctMemberHomes
            self.tag = .hasDistinctMemberHomes
        }

        private init(tag: Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes.Tag, hasDistinctMemberHomes: Bool?) {
            self.tag = tag
            self.hasDistinctMemberHomes = hasDistinctMemberHomes
        }
    }
}

extension Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamHasDistinctMemberHomesValueHasDistinctMemberHomes {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasDistinctMemberHomes = "has_distinct_member_homes"
    }
}
