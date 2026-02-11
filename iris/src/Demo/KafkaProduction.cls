Class Demo.KafkaProduction Extends Ens.Production
{

XData ProductionDefinition
{
<Production Name="Demo.KafkaProduction" LogGeneralTraceEvents="false">
  <Description></Description>
  <ActorPoolSize>2</ActorPoolSize>
  <Item Name="EnsLib.Kafka.Service" Category="" ClassName="EnsLib.Kafka.Service" PoolSize="1" Enabled="true" Foreground="false" Comment="" LogTraceEvents="false" Schedule="">
    <Setting Target="Adapter" Name="GroupID">iris-cdc-production-consumer</Setting>
    <Setting Target="Adapter" Name="Servers">kafka:9092</Setting>
    <Setting Target="Adapter" Name="Topic">cdc.demo.dbo.orders</Setting>
    <Setting Target="Host" Name="TargetConfigNames">Demo.DummyBP</Setting>
    <Setting Target="Adapter" Name="SASLMechanism"></Setting>
    <Setting Target="Adapter" Name="SecurityProtocol"></Setting>
  </Item>
  <Item Name="EnsLib.Kafka.Operation" Category="" ClassName="EnsLib.Kafka.Operation" PoolSize="1" Enabled="false" Foreground="false" Comment="" LogTraceEvents="false" Schedule="">
  </Item>
  <Item Name="Demo.DummyBP" Category="" ClassName="Demo.DummyBP" PoolSize="1" Enabled="true" Foreground="false" Comment="" LogTraceEvents="false" Schedule="">
  </Item>
</Production>
}

}
