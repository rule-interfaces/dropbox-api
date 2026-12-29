import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsObjectLabelAddedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsObjectLabelAddedDetails.Tag
        public var labelType: Dropbox.TeamLogLabelType

        public init(labelType: Dropbox.TeamLogLabelType) {
            self.labelType = labelType
            self.tag = .objectLabelAddedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsObjectLabelAddedDetails.Tag, labelType: Dropbox.TeamLogLabelType) {
            self.tag = tag
            self.labelType = labelType
        }
    }
}

extension Dropbox.TeamLogEventDetailsObjectLabelAddedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsObjectLabelAddedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelAddedDetails = "object_label_added_details"
    }
}
