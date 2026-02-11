Class Demo.CdcOrderItems Extends %Persistent
{

Property Topic As %String(MAXLEN = 200);

Property KafkaKey As %String(MAXLEN = 200);

Property Payload As %String(MAXLEN = 1048576);

Property CreatedAt As %TimeStamp;

Storage Default
{
<Data name="CdcOrderItemsDefaultData">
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
<DataLocation>^Demo.CdcOrderItemsD</DataLocation>
<DefaultData>CdcOrderItemsDefaultData</DefaultData>
<IdLocation>^Demo.CdcOrderItemsD</IdLocation>
<IndexLocation>^Demo.CdcOrderItemsI</IndexLocation>
<StreamLocation>^Demo.CdcOrderItemsS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
