import Database
import DesignDatabaseCore
import DesignDatabaseRuntime
import Foundation
import LayoutDesignDatabaseSchema

/// Owns one test's SQLite container; corruption injection uses only public transactions.
actor LayoutSQLiteTestContainerProvider: DesignDatabaseRuntimeContainerProviding {
    private let path: String
    private var container: DBContainer?

    init(path: String) { self.path = path }

    func openContainer(
        for locator: DesignDatabaseLocator,
        registration: DesignDatabaseRuntimeRegistrationBundle
    ) async throws(DesignDatabaseRuntimeError) -> DBContainer {
        do {
            let opened = try await DBContainer.sqlite(
                for: registration.schema, path: path,
                monotonicClock: LayoutDatabaseTestMonotonicClock(),
                wallClock: LayoutDatabaseTestWallClock(),
                runtimeConfiguration: registration.runtimeConfiguration,
                security: .disabled
            )
            container = opened
            return opened
        } catch { throw .containerProviderFailed(reason: String(describing: error)) }
    }

    func rewriteLayoutPage(_ page: LayoutDatabaseFacetPage) async throws {
        guard let container else {
            throw DesignDatabaseRuntimeError.containerProviderFailed(
                reason: "The test SQLite container is unavailable."
            )
        }
        try await container.newContext().withTransaction { transaction in
            try await transaction.save(page, precondition: .exists)
        }
    }
}
