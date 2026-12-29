import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSuggestionsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSuggestionsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSuggestionsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSuggestionsChangePolicy = "member_suggestions_change_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMicrosoftLoginChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .microsoftLoginChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMicrosoftLoginChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftLoginChangePolicy = "microsoft_login_change_policy"
    }
}
