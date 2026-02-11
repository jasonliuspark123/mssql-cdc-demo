Class Demo.Setup Extends %RegisteredObject
{

ClassMethod StartConsumer()
{
  // Start the consumer in the background.
  // Job ##class(Demo.KafkaConsumer).Run()
}

}
