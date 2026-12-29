import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorCantMoveIntoFamily: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorCantMoveIntoFamily.Tag
        public var cantMoveIntoFamily: Dropbox.FilesMoveIntoFamilyError

        public init(cantMoveIntoFamily: Dropbox.FilesMoveIntoFamilyError) {
            self.cantMoveIntoFamily = cantMoveIntoFamily
            self.tag = .cantMoveIntoFamily
        }

        private init(tag: Dropbox.FilesRelocationErrorCantMoveIntoFamily.Tag, cantMoveIntoFamily: Dropbox.FilesMoveIntoFamilyError) {
            self.tag = tag
            self.cantMoveIntoFamily = cantMoveIntoFamily
        }
    }
}

extension Dropbox.FilesRelocationErrorCantMoveIntoFamily.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorCantMoveIntoFamily {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cantMoveIntoFamily = "cant_move_into_family"
    }
}
