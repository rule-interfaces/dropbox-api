import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupDescriptionUpdatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails.Tag

        public init() {
            self.tag = .groupDescriptionUpdatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupDescriptionUpdatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDescriptionUpdatedDetails = "group_description_updated_details"
    }
}
