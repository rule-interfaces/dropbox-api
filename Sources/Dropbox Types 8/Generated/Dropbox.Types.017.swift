public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingGetFileMetadataBatchResult: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var result: Dropbox.SharingGetFileMetadataIndividualResult

        public init(file: String, result: Dropbox.SharingGetFileMetadataIndividualResult) {
            self.file = file
            self.result = result
        }
    }
}
