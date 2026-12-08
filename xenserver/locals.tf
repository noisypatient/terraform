locals {
  networks = {
    for name, network in data.xenserver_network.networks :
    name => network.data_items[0].uuid
  }
}