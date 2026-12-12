from fastapi import Request


from ficus.database.data_store import DataStore


def data_store(request: Request) -> DataStore:
    # app.state is untyped: main.py's lifespan sets data_store to a DataStore.
    store: DataStore = request.app.state.data_store
    return store
