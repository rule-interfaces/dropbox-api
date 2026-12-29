import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgBinderRemoveSection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgBinderRemoveSection.Tag

        public init() {
            self.tag = .binderRemoveSection
        }

        private init(tag: Dropbox.TeamLogEventTypeArgBinderRemoveSection.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgBinderRemoveSection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgBinderRemoveSection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRemoveSection = "binder_remove_section"
    }
}
