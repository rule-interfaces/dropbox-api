import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashFirstLaunchedExtension: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension.Tag

        public init() {
            self.tag = .dashFirstLaunchedExtension
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashFirstLaunchedExtension {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedExtension = "dash_first_launched_extension"
    }
}
