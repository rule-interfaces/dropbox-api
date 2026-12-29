public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderResult: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesFolderMetadata

        public init(metadata: Dropbox.FilesFolderMetadata) {
            self.metadata = metadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteResult: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesMetadata

        public init(metadata: Dropbox.FilesMetadata) {
            self.metadata = metadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDownloadZipResult: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesFolderMetadata

        public init(metadata: Dropbox.FilesFolderMetadata) {
            self.metadata = metadata
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesExportResult: Hashable, Sendable, JSON.Coded {
        public var exportMetadata: Dropbox.FilesExportMetadata
        public var fileMetadata: Dropbox.FilesFileMetadata

        public init(exportMetadata: Dropbox.FilesExportMetadata, fileMetadata: Dropbox.FilesFileMetadata) {
            self.exportMetadata = exportMetadata
            self.fileMetadata = fileMetadata
        }
    }
}
