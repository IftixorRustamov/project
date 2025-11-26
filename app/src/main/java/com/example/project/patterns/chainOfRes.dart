abstract class DeliveryStage {
  DeliveryStage? next;

  DeliveryStage setNext(DeliveryStage handler) {
    next = handler;
    return this;
  }

  void process(String packageStatus) {
    if (!handle(packageStatus)) {
      if (next != null) {
        next!.process(packageStatus);
      } else {
        print("No handler could process the status: '$packageStatus'");
      }
    }
  }

  bool handle(String packageStatus);
}




// ***********************************************************************
class WarehouseHandler extends DeliveryStage {
  @override
  bool handle(String packageStatus) {
    if (packageStatus == "at_warehouse") {
      print("🏭 Package arrived at warehouse.");
      return true;
    }
    return false;
  }
}






// ***********************************************************************
class TransportHandler extends DeliveryStage {
  @override
  bool handle(String packageStatus) {
    if (packageStatus == "in_transport") {
      print("🚚 Package is on the way.");
      return true;
    }
    return false;
  }
}






// ***********************************************************************
class CourierHandler extends DeliveryStage {
  @override
  bool handle(String packageStatus) {
    if (packageStatus == "out_for_delivery") {
      print("🚀 Package is being delivered to the customer.");
      return true;
    }
    return false;
  }
}




// ***********************************************************************
void main() {
  final warehouse = WarehouseHandler();
  final transport = TransportHandler();
  final courier = CourierHandler();

  warehouse.setNext(transport);
  transport.setNext(courier);

  final chain = warehouse;

  chain.process("at_warehouse");
  chain.process("in_transport");
  chain.process("out_for_delivery");
  chain.process("unknown_status");
}
