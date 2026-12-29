import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRenameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRenameDetails.Tag
        public var relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]

        public init(relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.relocateActionDetails = relocateActionDetails
            self.tag = .fileRenameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRenameDetails.Tag, relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.tag = tag
            self.relocateActionDetails = relocateActionDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRenameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRenameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRenameDetails = "file_rename_details"
    }
}
