public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DropboxContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Paper: Paper.Interface, Sendable {
        public protocol Interface {
            var docs: DropboxContracts1.Paper.Docs { get }
            var folders: DropboxContracts1.Paper.Folders { get }
        }
    }
}

extension DropboxContracts1.Paper: HTTP.Interface {}
