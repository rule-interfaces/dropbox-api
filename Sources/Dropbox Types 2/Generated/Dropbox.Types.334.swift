import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsUserTagsRemovedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsUserTagsRemovedDetails.Tag
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.tag = .userTagsRemovedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsUserTagsRemovedDetails.Tag, values: [String]) {
            self.tag = tag
            self.values = values
        }
    }
}

extension Dropbox.TeamLogEventDetailsUserTagsRemovedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsUserTagsRemovedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTagsRemovedDetails = "user_tags_removed_details"
    }
}
