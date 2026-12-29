import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShmodelEnableDownloads: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShmodelEnableDownloads.Tag

        public init() {
            self.tag = .shmodelEnableDownloads
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShmodelEnableDownloads.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShmodelEnableDownloads.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShmodelEnableDownloads {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelEnableDownloads = "shmodel_enable_downloads"
    }
}
