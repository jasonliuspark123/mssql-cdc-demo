Class Demo.KafkaConsumer Extends %RegisteredObject
{

ClassMethod Run()
{
  Set settings = ##class(%External.Messaging.KafkaSettings).%New()
  Set settings.servers = "kafka:9092"
  Set settings.groupId = "iris-cdc-consumer"

  Set client = ##class(%External.Messaging.Client).CreateClient(settings, .sc)
  If $SYSTEM.Status.IsError(sc) {
    Do $SYSTEM.Status.DisplayError(sc)
    Quit
  }
#;   Set consumerSettings = "{""key.deserializer"":""org.apache.kafka.common.serialization.StringDeserializer""}"
#;   Set tSC = client.UpdateConsumerConfig(consumerSettings)
#;   If $SYSTEM.Status.IsError(tSC) {
#;     Do $SYSTEM.Status.DisplayError(tSC)
#;     Quit
#;   }

  Set receiveSettings = ##class(%External.Messaging.KafkaReceiveSettings).%New()
  Set receiveSettings.pollTimeout = 1000

  #dim messages As %ListOfObjects
  Set topics = ..Topics()
  write "Consuming topics: ", topics, !
  For {
    For i = 1:1:$L(topics, ",") {
      Set topic = $P(topics, ",", i)
      Set sc = client.ReceiveMessage(topic, .messages, receiveSettings.ToJSON())
      If $SYSTEM.Status.IsError(sc) {
        Do $SYSTEM.Status.DisplayError(sc)
        Continue
      }

      Do ..HandleMessages(topic, messages)
    }

    Hang 1
  }
}

ClassMethod ClassForTopic(topic As %String) As %String
{
  If topic = "cdc.demo.dbo.customers" Quit "Demo.CdcCustomers"
  If topic = "cdc.demo.dbo.orders" Quit "Demo.CdcOrders"
  If topic = "cdc.demo.dbo.order_items" Quit "Demo.CdcOrderItems"
  If topic = "cdc.demo.dbo.products" Quit "Demo.CdcProducts"
  Quit ""
}

ClassMethod Topics() As %String
{
  Quit "cdc.demo.dbo.customers,cdc.demo.dbo.orders,cdc.demo.dbo.order_items,cdc.demo.dbo.products"
}

ClassMethod HandleMessages(topic As %String, messages As %ListOfObjects)
{
  If '$IsObject(messages) {
    Quit
  }

  Set count = messages.Size
  write "Received ", count, " messages from topic ", topic, !
  For i = 1:1:count {
    Set msg = messages.GetAt(i)
    Do ..SaveMessage(topic, msg)
  }
}

ClassMethod SaveMessage(topic As %String, msg As %DynamicObject)
{
  set className = ""
  Set className = ..ClassForTopic(topic)
  write "Saving message to class ", className, !
  If className = "" {
    Quit
  }

  Set obj = $classmethod(className, "%New")
  Set obj.Topic = topic
  Set obj.KafkaKey = msg.key
  Set obj.Payload = $Select(msg.value'="": msg.value, 1: msg.binaryValue)
  Set obj.CreatedAt = $ZDATETIME($H, 3)
  zw obj
  Set sc = obj.%Save()
  If $SYSTEM.Status.IsError(sc) {
    Do $SYSTEM.Status.DisplayError(sc)
  }
}

}
