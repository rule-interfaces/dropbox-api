import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsUserTagsAddedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsUserTagsAddedDetails.Tag
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.tag = .userTagsAddedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsUserTagsAddedDetails.Tag, values: [String]) {
            self.tag = tag
            self.values = values
        }
    }
}

extension Dropbox.TeamLogEventDetailsUserTagsAddedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsUserTagsAddedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTagsAddedDetails = "user_tags_added_details"
    }
}
