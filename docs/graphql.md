title: GraphQL
lead: Send a GraphQL query from a file, with its variables, as a JSON body.

Write the query into `query.graphql`:

```graphql
query User($id: Int!) {
  user(id: $id) {
    name
    age
  }
}
```

Send it with two fields. `query=@query.graphql` is the text of the file, and `variables:=` takes JSON:

```sh
bloodrush :8080/graphql query=@query.graphql variables:='{"id": 7}'
```

Bloodrush sends:

```http
POST /graphql HTTP/1.1
Content-Type: application/json
Content-Length: 104

{
    "query": "query User($id: Int!) {\n  user(id: $id) {\n    name\n    age\n  }\n}\n",
    "variables": {
        "id": 7
    }
}
```

The server responds:

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 41

{
    "data": {
        "user": {
            "name": "Ada",
            "age": 36
        }
    }
}
```

| You write | Meaning |
|---|---|
| `query=@query.graphql` | The query from a file |
| `query='{ users { name } }'` | A short query in the command. Quote it. |
| `variables:='{"id": 7}'` | All variables as one JSON object |
| `'variables[id]:=7'` | One variable, as in [nested JSON](json#objects) |
| `operationName=User` | The operation to run, if the file has more than one |

## Print one value

[`--select`](output#print-one-value) prints a value without the levels around it:

```sh
bloodrush --select data.user.name \
  :8080/graphql query=@query.graphql 'variables[id]:=7'
```

```text
Ada
```

## Errors

Many GraphQL servers answer `200` also when a query fails, and describe the problem in `errors`. `--check-status` does not see that. In a [test](tests), check a value of `data`:

```toml
[request.user-query]
send = """
POST http://localhost:8080/graphql
query=@{{dir}}/query.graphql variables[id]:=7
"""

[request.user-query.expect]
status = 200
body."data.user.name" = "Ada"
```

If the user does not exist, the test fails:

```text
FAIL  user-query  200  2.7 ms
      body data.user.name is missing, expected "Ada"

0 passed, 1 failed
```
