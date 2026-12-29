import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashFirstLaunchedExtension: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashFirstLaunchedExtension.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashFirstLaunchedExtension
        }

        private init(tag: Dropbox.TeamLogEventTypeDashFirstLaunchedExtension.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashFirstLaunchedExtension.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashFirstLaunchedExtension {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedExtension = "dash_first_launched_extension"
    }
}
