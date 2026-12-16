<#import "/$/modelbase.ftl" as modelbase>
<#import "/$/tatabase4js.ftl" as tatabase4js>
<#macro print_input_value input indent>
  <#if (input.type!"") == "date">
${""?left_pad(indent)}${js.nameVariable(input.id)}: '${tatabase.date()}',
  <#elseif (input.type!"") == "number">
${""?left_pad(indent)}${js.nameVariable(input.id)}: '${tatabase.number(1, 100)}',
  <#elseif (input.type!"") == "select">
    <#if input.value("data")?starts_with("enum[") && input.value("data")?contains(":")>
      <#assign opts = typebase.enumtype(input.value("data"))>
${""?left_pad(indent)}${js.nameVariable(input.id)}: '${opts[1].code}',
    <#else>
${""?left_pad(indent)}${js.nameVariable(input.id)}: '10',
    </#if>
  <#elseif (input.type!"") == "cascade">
${""?left_pad(indent)}${js.nameVariable(input.id)}: ['10','20','30'],
  <#elseif (input.type!"") == "multiselect">
${""?left_pad(indent)}${js.nameVariable(input.id)}: ['ABC','BCD','CDE'],
  <#elseif (input.type!"") == "tags">
${""?left_pad(indent)}${js.nameVariable(input.id)}: ['${tatabase.string(10)}','${tatabase.string(10)}','${tatabase.string(10)}'],
  <#elseif (input.type!"") == "avatar">
${""?left_pad(indent)}${js.nameVariable(input.id)}: '${tatabase.avatar()}',
  <#elseif (input.type!"") == "images">
${""?left_pad(indent)}${js.nameVariable(input.id)}: [{
${""?left_pad(indent)}  id: '${tatabase.number(1, 100, 0)}', url: '${tatabase.image()}',
${""?left_pad(indent)}},{
${""?left_pad(indent)}  id: '${tatabase.number(1, 100, 0)}', url: '${tatabase.image()}',
${""?left_pad(indent)}},{
${""?left_pad(indent)}  id: '${tatabase.number(1, 100, 0)}', url: '${tatabase.image()}',
${""?left_pad(indent)}}],
  <#elseif (input.type!"") == "files" || (input.type!"") == "videos">
${""?left_pad(indent)}${js.nameVariable(input.id)}: [{
${""?left_pad(indent)}  id: '${tatabase.number(1, 100, 0)}', url: '${tatabase.string(10)}',
${""?left_pad(indent)}},{
${""?left_pad(indent)}  id: '${tatabase.number(1, 100, 0)}', url: '${tatabase.string(10)}',
${""?left_pad(indent)}},{
${""?left_pad(indent)}  id: '${tatabase.number(1, 100, 0)}', url: '${tatabase.string(10)}',
${""?left_pad(indent)}}],
  <#elseif (input.type!"") == "time">
${""?left_pad(indent)}${js.nameVariable(input.id)}: '10:10',
  <#else>
${""?left_pad(indent)}${js.nameVariable(input.id)}: '${tatabase.string(10)}',
  </#if>
</#macro>
let sdk
if (typeof sdk === 'undefined') {
  sdk = {};
}
<#assign visited_resources = {}>
<#-- 首先根据MODELBASE定义 -->
<#list model.objects as obj>
  <#if visited_resources[obj.name]??><#continue></#if>
  <#assign visited_resources += {obj.name:obj}>
  <#assign visited_resources += {inflector.pluralize(obj.name):obj}>

sdk.fetch${js.nameType(obj.name)} = async (params) => {
  await new Promise(r => setTimeout(r, 300 + Math.random() * 300))
  return {
  <#list obj.attributes as attr>
    ${modelbase.get_attribute_sql_name(attr)}: ${tatabase4js.get_attribute_test_value(attr)},
  </#list>
  }
};

sdk.fetch${js.nameType(inflector.pluralize(obj.name))} = async (params, start, limit) => {
  await new Promise(r => setTimeout(r, 300 + Math.random() * 300))
  return {
    total: 100,
    data: [{
  <#list 1..20 as i>      
    <#if i != 1>
    },{
    </#if>
    <#list obj.attributes as attr>
    ${modelbase.get_attribute_sql_name(attr)}: ${tatabase4js.get_attribute_test_value(attr)},
    </#list>
  </#list>   
    }]
  };
};

sdk.save${js.nameType(obj.name)} = async (params) => {
  await new Promise(r => setTimeout(r, 300 + Math.random() * 300));
  return {
    success: true,
    data: params,
    message: '保存成功',
  };
};
  <#if obj.isLabelled("composite")>
    <#if visited_resources[obj.name + "SeriesData"]??><#continue></#if>
    <#assign visited_resources += {obj.name + "SeriesData":obj}>
    <#assign numAttrs = []>
    <#assign dimAttrs = []>
    <#list obj.attributes as attr>
      <#if attr.type.name == "number">
        <#assign numAttrs += [attr]>
      <#elseif attr.isLabelled("dimension")>
        <#assign dimAttrs += [attr]>
      </#if>
    </#list>
    <#if numAttrs?size != 0 && dimAttrs?size != 0>

sdk.fetch${js.nameType(obj.name)}SeriesData = async (params) => {
  await new Promise(r => setTimeout(r, 300 + Math.random() * 300))
  return [
    { month: '1月',  category: '居民用电',   amount: 320 },
    { month: '1月',  category: '工商业用电', amount: 180 },
    { month: '2月',  category: '居民用电',   amount: 280 },
    { month: '2月',  category: '工商业用电', amount: 190 },
    { month: '3月',  category: '居民用电',   amount: 260 },
    { month: '3月',  category: '工商业用电', amount: 210 },
    { month: '4月',  category: '居民用电',   amount: 240 },
    { month: '4月',  category: '工商业用电', amount: 230 },
    { month: '5月',  category: '居民用电',   amount: 250 },
    { month: '5月',  category: '工商业用电', amount: 250 },
    { month: '6月',  category: '居民用电',   amount: 310 },
    { month: '6月',  category: '工商业用电', amount: 270 },
    { month: '7月',  category: '居民用电',   amount: 420 },
    { month: '7月',  category: '工商业用电', amount: 300 },
    { month: '8月',  category: '居民用电',   amount: 480 },
    { month: '8月',  category: '工商业用电', amount: 310 },
    { month: '9月',  category: '居民用电',   amount: 380 },
    { month: '9月',  category: '工商业用电', amount: 280 },
    { month: '10月', category: '居民用电',   amount: 300 },
    { month: '10月', category: '工商业用电', amount: 260 },
    { month: '11月', category: '居民用电',   amount: 290 },
    { month: '11月', category: '工商业用电', amount: 240 },
    { month: '12月', category: '居民用电',   amount: 340 },
    { month: '12月', category: '工商业用电', amount: 200 },
  ];
};
    </#if><#-- numAttrs?size != 0 && dimAttrs?size != 0 -->
  </#if><#-- obj.isLabelled("composite") -->
  <#if obj.isLabelled("tree")>
  </#if>
  <#if obj.isLabelled("graph")>
  </#if>
</#list>
<#-- 其次根据USEBASE定义 -->
<#list usecases![] as case>
</#list>
<#-- 最后才是GUIDBASE定义 -->
<#list app.pages as page>
  <#list page.widgets as widget>
    <#if widget.value("data")?starts_with("enum(")><#-- 这个必然是Options -->
      <#assign opt = typebase.enumref(widget.value("data"))>
      <#if visited_resources[opt.name]??><#continue></#if>
      <#assign visited_resources += {opt.name:opt}>

sdk.fetch${js.nameType(inflector.pluralize(opt.name))}AsOptions = async () => {
  const { rows } = sdk.fetch${js.nameType(inflector.pluralize(opt.name))}({}, 0, -1).data;
  const ret = [];
  for (let i = 0; i < rows.length; i++) {
    ret.push({ value: rows[i].${js.nameVariable(opt.code)}, label: rows[i].${js.nameVariable(opt.text)} });
  }
  return ret;
};    
    </#if>
    <#if !widget.id??><#continue></#if>
    <#if widget.value("data") == ""><#continue></#if>
    <#assign url = valuebase.url(widget.value("data"))>
    <#assign objname = url.resource>
    <#if objname?starts_with("$")><#continue></#if><#-- 引用数据，忽略 -->
    <#if (widget.type == "select" || widget.type == "multiselect") &&
         widget.value("data","")?starts_with("enum[") &&
         typebase.enumtype(widget.value("data"))?size == 1>
      <#assign opt = typebase.enumtype(widget.value("data"))?first>
      <#if visited_resources[opt.name + "Options"]??><#continue></#if>
      <#assign visited_resources += {opt.name + "Options":opt.name}>

sdk.fetch${js.nameType(inflector.pluralize(opt.name))}AsOptions = async () => {
  await new Promise(r => setTimeout(r, 300 + Math.random() * 300))
  return [{
    value: '10', label: '${tatabase.string(5)}',
  },{
    value: '20', label: '${tatabase.string(5)}',
  },{
    value: '30', label: '${tatabase.string(5)}',
  },{
    value: '40', label: '${tatabase.string(5)}',
  },{
    value: '50', label: '${tatabase.string(5)}',
  },{
    value: '60', label: '${tatabase.string(5)}',
  },{
    value: '70', label: '${tatabase.string(5)}',
  }];
};
    <#elseif widget.type == "cascade" &&
             widget.value("data","")?starts_with("enum[") &&
             typebase.enumtype(widget.value("data"))?size == 1>
      <#assign opt = typebase.enumtype(widget.value("data"))?first>
      <#if visited_resources[opt.name + "Options"]??><#continue></#if>
      <#assign visited_resources += {opt.name + "Options":opt.name}>

sdk.fetch${js.nameType(inflector.pluralize(opt.name))}AsOptions = async (parentValue) => {
  await new Promise(r => setTimeout(r, 300 + Math.random() * 300))
  return [{
    value: '10', label: '${tatabase.string(5)}',
  },{
    value: '20', label: '${tatabase.string(5)}',
  },{
    value: '30', label: '${tatabase.string(5)}',
  },{
    value: '40', label: '${tatabase.string(5)}',
  },{
    value: '50', label: '${tatabase.string(5)}',
  },{
    value: '60', label: '${tatabase.string(5)}',
  },{
    value: '70', label: '${tatabase.string(5)}',
  }];
}
    <#elseif widget.type == "entry_form" || widget.type == "display_form">
      <#if visited_resources[objname]??><#continue></#if>
      <#assign visited_resources += {objname:objname}>

sdk.fetch${js.nameType(objname)} = async (params) => {
  return {
      <#list widget.children as child>
<@print_input_value input=child indent=4 />
      </#list>    
  }
};
    <#elseif widget.type == "paged_table" || widget.type == "fixed_table" || 
             widget.type == "excel_form" || widget.type == "paged_grid" ||
             widget.type == "time_grid" || widget.type == "list_view" ||
             widget.type == "grid_view" || widget.type == "split_list">
      <#if visited_resources[inflector.pluralize(objname)]??><#continue></#if>
      <#assign visited_resources += {inflector.pluralize(objname):objname}>

sdk.fetch${js.nameType(inflector.pluralize(objname))} = async (params, start, limit) => {
  return {
    total: 100,
    data: [{
      <#list 1..20 as i>      
        <#if i != 1>
    },{
       </#if>
        <#list widget.children as child>
          <#if !child.id??><#continue></#if>
          <#if child.type == "date">
      ${js.nameVariable(child.id)}: '${tatabase.date()}',  
          <#elseif child.type == "number">
      ${js.nameVariable(child.id)}: '${tatabase.number(1, 100)}',  
          <#elseif child.type == "select">
            <#if child.value("data") == "">
      ${js.nameVariable(child.id)}: 'BCD', 
            <#elseif child.value("data")?starts_with("enum[") && child.value("data")?contains(":")>
              <#assign vals = typebase.enumtype(child.value("data"))>
      ${js.nameVariable(child.id)}: '${vals[1].code}', 
            <#elseif child.value("data")?starts_with("enum[")>
      ${js.nameVariable(child.id)}: '2', 
            </#if>
          <#elseif child.type == "multiselect">
            <#if child.value("data") == "">
      ${js.nameVariable(child.id)}: ['ABC', 'BCD', 'CDE'],  
            <#elseif child.value("data")?starts_with("enum[") && child.value("data")?contains(":")>
              <#assign vals = typebase.enumtype(child.value("data"))>
      ${js.nameVariable(child.id)}: ['${vals[0].code}', '${vals[1].code}'],  
            <#elseif child.value("data")?starts_with("enum[")>
      ${js.nameVariable(child.id)}: ['1','2','3'], 
            </#if>
          <#else>
      ${js.nameVariable(child.id)}: '${tatabase.string(10)}',
          </#if>
        </#list>    
      </#list>  
    }]
  };
};
      <#assign group = widget.value("group")>
      <#if group != "">
        <#assign groupRes = valuebase.url(group)>
        <#if visited_resources[inflector.pluralize(groupRes.resource)]??><#continue></#if>
        <#assign visited_resources += {inflector.pluralize(groupRes.resource):objname}>

sdk.fetch${js.nameType(inflector.pluralize(groupRes.resource))} = async (params, start, limit) => {
  return {
    total: 10,
    data: [{
      <#list 1..10 as i>      
        <#if i != 1>
    },{
       </#if>
      ${js.nameVariable(groupRes.resource)}Id: '${i?string}',   
      ${js.nameVariable(groupRes.resource)}Name: '${tatabase.string(10)}',  
      </#list>  
    }]
  };
};
      </#if>
    <#elseif widget.type == "chart"><#-- chart数据单独处理 -->
      <#if visited_resources[objname + "ChartData"]??><#continue></#if>
      <#assign visited_resources += {objname + "ChartData":""}>

sdk.fetch${js.nameType(inflector.pluralize(objname))}AsChartData = async (params, start, limit) => {
  return [
    { month: '1月',  category: '居民用电',   amount: 320 },
    { month: '1月',  category: '工商业用电', amount: 180 },
    { month: '2月',  category: '居民用电',   amount: 280 },
    { month: '2月',  category: '工商业用电', amount: 190 },
    { month: '3月',  category: '居民用电',   amount: 260 },
    { month: '3月',  category: '工商业用电', amount: 210 },
    { month: '4月',  category: '居民用电',   amount: 240 },
    { month: '4月',  category: '工商业用电', amount: 230 },
    { month: '5月',  category: '居民用电',   amount: 250 },
    { month: '5月',  category: '工商业用电', amount: 250 },
    { month: '6月',  category: '居民用电',   amount: 310 },
    { month: '6月',  category: '工商业用电', amount: 270 },
    { month: '7月',  category: '居民用电',   amount: 420 },
    { month: '7月',  category: '工商业用电', amount: 300 },
    { month: '8月',  category: '居民用电',   amount: 480 },
    { month: '8月',  category: '工商业用电', amount: 310 },
    { month: '9月',  category: '居民用电',   amount: 380 },
    { month: '9月',  category: '工商业用电', amount: 280 },
    { month: '10月', category: '居民用电',   amount: 300 },
    { month: '10月', category: '工商业用电', amount: 260 },
    { month: '11月', category: '居民用电',   amount: 290 },
    { month: '11月', category: '工商业用电', amount: 240 },
    { month: '12月', category: '居民用电',   amount: 340 },
    { month: '12月', category: '工商业用电', amount: 200 },
  ]
};    
    </#if>
  </#list>
  <#if page.value("data") != ""><#-- 页面定义的数据来源 -->
    <#assign url = valuebase.url(page.value("data"))>
    <#if visited_resources[url.resource]??><#continue></#if>
    <#assign visited_resources += {url.resource:url.resource}>

sdk.fetch${js.nameType(url.resource)} = async (params) => {
  return {
    <#list page.widgets as widget>
      <#if !widget.value("data")?starts_with("$" + url.resource)><#continue></#if>
      <#list widget.children as child>
<@print_input_value input=child indent=4 />
      </#list>
    </#list>
  };
};
  </#if>
</#list>
export default sdk