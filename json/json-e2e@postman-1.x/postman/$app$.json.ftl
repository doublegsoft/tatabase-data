{
  "info": {
    "_postman_id": "aam-test-collection",
    "name": "Automation Test Cases",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
<#list testcases as case>
    {
      "name": "${(case.name!('case_' + (case?index + 1)))?json_string}",
      "item": [
  <#list case.prerequisite as objVal>
    <#assign persObj = model.findObjectByName(objVal.name)>
    <#assign bodyJson>{<#list objVal.attributeValues as attrVal><#assign persAttr = persObj.getAttribute(attrVal.name)>"${attrVal.name?json_string}": ${attrVal.value}<#sep>, </#list>}</#assign>
        {
          "name": "${(objVal.name + '_' + (objVal?index + 1))?json_string}",
          "request": {
            "method": "POST",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "${bodyJson?json_string}",
              "options": {
                "raw": {
                  "language": "json"
                }
              }
            },
            "url": {
              "raw": "{{baseUrl}}/api/${persObj.plural!objVal.name}",
              "host": [
                "{{baseUrl}}"
              ],
              "path": [
                "api",
                "${persObj.plural!objVal.name}"
              ]
            }
          },
          "response": []
        }<#if objVal?has_next>,</#if>
  </#list>
      ]
    }<#if case?has_next>,</#if>
</#list>
  ]
}