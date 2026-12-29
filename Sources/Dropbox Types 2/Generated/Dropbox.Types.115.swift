import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgApplyNamingConvention: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgApplyNamingConvention.Tag

        public init() {
            self.tag = .applyNamingConvention
        }

        private init(tag: Dropbox.TeamLogEventTypeArgApplyNamingConvention.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgApplyNamingConvention.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgApplyNamingConvention {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyNamingConvention = "apply_naming_convention"
    }
}
