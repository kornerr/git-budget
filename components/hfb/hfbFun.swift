func hfbIdToNone(_ id: Int) -> Int? {
    id >= 0 ? id : nil
}

func hfbNoneToId(_ id: Int?) -> Int {
    if let id {
        return id
    }

    return -1
}
