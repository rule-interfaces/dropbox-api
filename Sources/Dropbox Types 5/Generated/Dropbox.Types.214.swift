import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileSaveCopyReferenceDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails.Tag
        public var relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]

        public init(relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.relocateActionDetails = relocateActionDetails
            self.tag = .fileSaveCopyReferenceDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails.Tag, relocateActionDetails: [Dropbox.TeamLogRelocateAssetReferencesLogInfo]) {
            self.tag = tag
            self.relocateActionDetails = relocateActionDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileSaveCopyReferenceDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSaveCopyReferenceDetails = "file_save_copy_reference_details"
    }
}
