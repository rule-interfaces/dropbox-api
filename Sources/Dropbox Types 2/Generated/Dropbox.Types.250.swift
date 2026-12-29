import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFlexibleFileNamesPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged.Tag

        public init() {
            self.tag = .flexibleFileNamesPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFlexibleFileNamesPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flexibleFileNamesPolicyChanged = "flexible_file_names_policy_changed"
    }
}
