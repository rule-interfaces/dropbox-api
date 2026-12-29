import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeObjectLabelUpdatedValue: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeObjectLabelUpdatedValue.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .objectLabelUpdatedValue
        }

        private init(tag: Dropbox.TeamLogEventTypeObjectLabelUpdatedValue.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeObjectLabelUpdatedValue.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeObjectLabelUpdatedValue {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelUpdatedValue = "object_label_updated_value"
    }
}
