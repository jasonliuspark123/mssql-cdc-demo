Class Demo.CdcOrders Extends %Persistent
{

Property Topic As %String(MAXLEN = 200);

Property KafkaKey As %String(MAXLEN = 200);

Property Payload As %String(MAXLEN = 1048576);

Property CreatedAt As %TimeStamp;

Storage Default
{
<Data name="CdcOrdersDefaultData">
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
<DataLocation>^Demo.CdcOrdersD</DataLocation>
<DefaultData>CdcOrdersDefaultData</DefaultData>
<IdLocation>^Demo.CdcOrdersD</IdLocation>
<IndexLocation>^Demo.CdcOrdersI</IndexLocation>
<StreamLocation>^Demo.CdcOrdersS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
