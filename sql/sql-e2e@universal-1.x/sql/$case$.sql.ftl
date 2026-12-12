<#list cases as case>
  <#list case.prerequisite as objVal>
    <#assign persObj = model.findObjectByName(objVal.name)>
insert into ${persObj.persistenceName} (<#t>
    <#list objVal.attributeValues as attrVal>
      <#assign persAttr = persObj.getAttribute(attrVal.name)>
      ${persAttr.persistenceName}<#if attrVal?has_next>,</#if><#t>
    </#list>
)
values (<#t>
    <#list objVal.attributeValues as attrVal>
      ${attrVal.value}<#if attrVal?has_next>,</#if><#t>
    </#list>
);
  </#list>
</#list>