#!/usr/bin/env bash
# AI-generated code (unreviewed by a human)
# Check field and item order in a YAML spec against a YAML JSON Schema.
# Usage: check_spec_order.sh <spec.yaml> [schema.yaml]
# Exit: 0 clean, 1 violations, 2 usage, IO, or parse error.

set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "usage: $(basename "$0") <spec.yaml> [schema.yaml]" >&2
  exit 2
fi

spec_path="$1"
schema_path="${2:-$(dirname "$0")/spec.schema.yaml}"

python3 - "$spec_path" "$schema_path" <<'PY'
import sys

try:
    import yaml
except ImportError:
    print("error: PyYAML is required", file=sys.stderr)
    sys.exit(2)

spec_path, schema_path = sys.argv[1], sys.argv[2]


def fail(message):
    print(f"error: {message}", file=sys.stderr)
    sys.exit(2)


try:
    with open(schema_path, encoding="utf-8") as handle:
        schema = yaml.safe_load(handle)
    with open(spec_path, encoding="utf-8") as handle:
        spec = yaml.safe_load(handle)
except OSError as error:
    fail(f"cannot read file: {error}")
except yaml.YAMLError as error:
    fail(f"invalid YAML: {error}")

if not isinstance(schema, dict):
    fail("schema is not a mapping")


def resolve(node, root):
    seen = set()
    while isinstance(node, dict) and "$ref" in node:
        ref = node["$ref"]
        if not isinstance(ref, str) or not ref.startswith("#/") or ref in seen:
            return {}
        seen.add(ref)
        target = root
        for part in ref[2:].split("/"):
            part = part.replace("~1", "/").replace("~0", "~")
            if not isinstance(target, dict) or part not in target:
                return {}
            target = target[part]
        node = target
    return node if isinstance(node, dict) else {}


def path_text(path):
    text = ""
    for part in path:
        if isinstance(part, int):
            text += f"[{part}]"
        else:
            text += f".{part}" if text else part
    return text or "$"


violations = []


def check(value, node, path, root):
    node = resolve(node, root)
    properties = node.get("properties")
    if isinstance(value, dict) and isinstance(properties, dict):
        actual = [key for key in value if key in properties]
        expected = [key for key in properties if key in value]
        if actual != expected:
            violations.append(
                f"{path_text(path)}: keys {actual} do not match schema order {expected}"
            )
        for key in actual:
            check(value[key], properties[key], path + [key], root)
    items = node.get("items")
    if isinstance(value, list) and isinstance(items, dict):
        item_schema = resolve(items, root)
        item_props = item_schema.get("properties")
        if isinstance(item_props, dict) and "id" in item_props:
            ids = [
                item["id"]
                for item in value
                if isinstance(item, dict) and isinstance(item.get("id"), str)
            ]
            if ids != sorted(ids):
                violations.append(f"{path_text(path)}: items not sorted by id: {ids}")
        for index, item in enumerate(value):
            check(item, item_schema, path + [index], root)


check(spec, schema, [], schema)

if violations:
    for violation in violations:
        print(violation)
    sys.exit(1)

print(f"ok: {spec_path}")
PY
