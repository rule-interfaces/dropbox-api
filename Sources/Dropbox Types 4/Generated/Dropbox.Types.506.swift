import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSpaceCapsTypeSoft: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSpaceCapsTypeSoft.Tag

        public init() {
            self.tag = .soft
        }

        private init(tag: Dropbox.TeamLogSpaceCapsTypeSoft.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSpaceCapsTypeSoft.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSpaceCapsTypeSoft {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case soft
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberSuggestionsPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberSuggestionsPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogMemberSuggestionsPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberSuggestionsPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberSuggestionsPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
