#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${r'${BASE_URL:-http://localhost:8080}'}"

<#list cases as case>
# ==========================================
# Case: ${case.name!('case_' + (case?index + 1))}
# ==========================================
  <#list case.prerequisite as objVal>
    <#assign persObj = model.findObjectByName(objVal.name)>
echo ">>> [${case.name!('case_' + (case?index + 1))}] ${objVal.name} #${objVal?index + 1}"
curl -sS -w "\nHTTP %{http_code}\n" -X POST "${r'${BASE_URL}'}/api/${persObj.plural!objVal.name}" \
  -H "Content-Type: application/json" \
  -d @- <<'EOF'
{<#list objVal.attributeValues as attrVal><#assign persAttr = persObj.getAttribute(attrVal.name)><#assign v = (attrVal.value!'null')?string><#if v?starts_with("'") && v?ends_with("'")><#assign jsonVal = '"' + v?substring(1, v?length - 1)?replace("''", "'")?json_string + '"'><#else><#assign jsonVal = v></#if>"${attrVal.name?json_string}": ${jsonVal}<#sep>, </#list>}
EOF

  </#list>
</#list>