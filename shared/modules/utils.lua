D4TJobs = D4TJobs or {}

function D4TJobs.Job(id)
    return Jobs[id]
end

function D4TJobs.Distance(a, b)
    return #(a - b)
end

function D4TJobs.Json(value)
    return json.encode(value or {})
end

function D4TJobs.Decode(value)
    if not value or value == '' then
        return {}
    end

    local ok, result = pcall(json.decode, value)

    if ok and type(result) == 'table' then
        return result
    end

    return {}
end
