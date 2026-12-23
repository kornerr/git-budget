func hsIdToNone(_ id: Int) -> Int? {
    id >= 0 ? id : nil
}

func hsNoneToId(_ id: Int?) -> Int {
    if let id {
        return id
    }

    return -1
}
