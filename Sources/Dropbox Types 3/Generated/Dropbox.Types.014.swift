import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgObjectLabelUpdatedValue: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue.Tag

        public init() {
            self.tag = .objectLabelUpdatedValue
        }

        private init(tag: Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgObjectLabelUpdatedValue {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelUpdatedValue = "object_label_updated_value"
    }
}
