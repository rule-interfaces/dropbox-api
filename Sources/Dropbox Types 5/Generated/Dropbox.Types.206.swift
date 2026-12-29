import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSuggestMembersPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSuggestMembersPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamPoliciesSuggestMembersPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSuggestMembersPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSuggestMembersPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
