import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsObjectLabelUpdatedValueDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails.Tag
        public var labelType: Dropbox.TeamLogLabelType

        public init(labelType: Dropbox.TeamLogLabelType) {
            self.labelType = labelType
            self.tag = .objectLabelUpdatedValueDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails.Tag, labelType: Dropbox.TeamLogLabelType) {
            self.tag = tag
            self.labelType = labelType
        }
    }
}

extension Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsObjectLabelUpdatedValueDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelUpdatedValueDetails = "object_label_updated_value_details"
    }
}
