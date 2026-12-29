import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShmodelDisableDownloads: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShmodelDisableDownloads.Tag

        public init() {
            self.tag = .shmodelDisableDownloads
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShmodelDisableDownloads.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShmodelDisableDownloads.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShmodelDisableDownloads {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelDisableDownloads = "shmodel_disable_downloads"
    }
}
