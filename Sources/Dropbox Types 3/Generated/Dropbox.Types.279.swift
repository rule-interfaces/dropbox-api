import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSuggestionsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy.Tag

        public init() {
            self.tag = .memberSuggestionsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSuggestionsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSuggestionsChangePolicy = "member_suggestions_change_policy"
    }
}
