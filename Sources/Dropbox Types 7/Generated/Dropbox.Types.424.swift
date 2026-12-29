import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantMoveIntoVault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantMoveIntoVault.Tag
        public var cantMoveIntoVault: Dropbox.FilesMoveIntoVaultError

        public init(cantMoveIntoVault: Dropbox.FilesMoveIntoVaultError) {
            self.cantMoveIntoVault = cantMoveIntoVault
            self.tag = .cantMoveIntoVault
        }

        private init(tag: Dropbox.FilesRelocationErrorCantMoveIntoVault.Tag, cantMoveIntoVault: Dropbox.FilesMoveIntoVaultError) {
            self.tag = tag
            self.cantMoveIntoVault = cantMoveIntoVault
        }
    }
}

extension Dropbox.FilesRelocationErrorCantMoveIntoVault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantMoveIntoVault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveIntoVault = "cant_move_into_vault"
    }
}
