import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileCopyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileCopyDetails.Tag
        public var relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]

        public init(relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.relocateActionDetails = relocateActionDetails
            self.tag = .fileCopyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileCopyDetails.Tag, relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.tag = tag
            self.relocateActionDetails = relocateActionDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileCopyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileCopyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCopyDetails = "file_copy_details"
    }
}
