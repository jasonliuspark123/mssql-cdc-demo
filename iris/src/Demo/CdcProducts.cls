Class Demo.CdcProducts Extends %Persistent
{

Property Topic As %String(MAXLEN = 200);

Property KafkaKey As %String(MAXLEN = 200);

Property Payload As %String(MAXLEN = 1048576);

Property CreatedAt As %TimeStamp;

Storage Default
{
<Data name="CdcProductsDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Topic</Value>
</Value>
<Value name="3">
<Value>KafkaKey</Value>
</Value>
<Value name="4">
<Value>Payload</Value>
</Value>
<Value name="5">
<Value>CreatedAt</Value>
</Value>
</Data>
<DataLocation>^Demo.CdcProductsD</DataLocation>
<DefaultData>CdcProductsDefaultData</DefaultData>
<IdLocation>^Demo.CdcProductsD</IdLocation>
<IndexLocation>^Demo.CdcProductsI</IndexLocation>
<StreamLocation>^Demo.CdcProductsS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
