import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsObjectLabelRemovedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails.Tag
        public var labelType: Dropbox.TeamLogLabelType

        public init(labelType: Dropbox.TeamLogLabelType) {
            self.labelType = labelType
            self.tag = .objectLabelRemovedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails.Tag, labelType: Dropbox.TeamLogLabelType) {
            self.tag = tag
            self.labelType = labelType
        }
    }
}

extension Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsObjectLabelRemovedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelRemovedDetails = "object_label_removed_details"
    }
}
