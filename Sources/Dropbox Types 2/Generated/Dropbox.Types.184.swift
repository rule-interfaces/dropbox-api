import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderReorderSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderReorderSection.Tag

        public init() {
            self.tag = .binderReorderSection
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderReorderSection.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderReorderSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderReorderSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderReorderSection = "binder_reorder_section"
    }
}
