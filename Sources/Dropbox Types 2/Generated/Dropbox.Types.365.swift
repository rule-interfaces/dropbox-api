import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSuggestDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSuggestDetails.Tag
        public var suggestedMembers: [String]

        public init(suggestedMembers: [String]) {
            self.suggestedMembers = suggestedMembers
            self.tag = .memberSuggestDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSuggestDetails.Tag, suggestedMembers: [String]) {
            self.tag = tag
            self.suggestedMembers = suggestedMembers
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSuggestDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSuggestDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSuggestDetails = "member_suggest_details"
    }
}
