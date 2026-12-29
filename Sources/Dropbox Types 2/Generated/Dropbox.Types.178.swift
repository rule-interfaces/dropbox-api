import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderAddSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderAddSection.Tag

        public init() {
            self.tag = .binderAddSection
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderAddSection.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderAddSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderAddSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderAddSection = "binder_add_section"
    }
}
