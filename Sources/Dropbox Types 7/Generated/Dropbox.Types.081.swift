import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchErrorCantMoveIntoVault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchErrorCantMoveIntoVault.Tag
        public var cantMoveIntoVault: Dropbox.FilesMoveIntoVaultError

        public init(cantMoveIntoVault: Dropbox.FilesMoveIntoVaultError) {
            self.cantMoveIntoVault = cantMoveIntoVault
            self.tag = .cantMoveIntoVault
        }

        private init(tag: Dropbox.FilesRelocationBatchErrorCantMoveIntoVault.Tag, cantMoveIntoVault: Dropbox.FilesMoveIntoVaultError) {
            self.tag = tag
            self.cantMoveIntoVault = cantMoveIntoVault
        }
    }
}

extension Dropbox.FilesRelocationBatchErrorCantMoveIntoVault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchErrorCantMoveIntoVault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveIntoVault = "cant_move_into_vault"
    }
}
