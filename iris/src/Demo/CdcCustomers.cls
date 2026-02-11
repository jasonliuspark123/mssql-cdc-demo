Class Demo.CdcCustomers Extends %Persistent
{

Property Topic As %String(MAXLEN = 200);

Property KafkaKey As %String(MAXLEN = 200);

Property Payload As %String(MAXLEN = 1048576);

Property CreatedAt As %TimeStamp;

Storage Default
{
<Data name="CdcCustomersDefaultData">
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
<DataLocation>^Demo.CdcCustomersD</DataLocation>
<DefaultData>CdcCustomersDefaultData</DefaultData>
<IdLocation>^Demo.CdcCustomersD</IdLocation>
<IndexLocation>^Demo.CdcCustomersI</IndexLocation>
<StreamLocation>^Demo.CdcCustomersS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
