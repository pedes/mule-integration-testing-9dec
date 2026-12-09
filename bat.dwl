import * from bat::BDD
import * from bat::Assertions
import * from bat::Mutable
import * from bat::Types

var context = HashMap()

fun authHeaders() = {
  Authorization: "Bearer " ++ (context.get('token') default "")
}
---
describe `Orders API` in [

  given `a valid access token` in [
    
  it should 'list orders with valid statuses' in [
    GET `https://munit-orders-app-dkptzv.5sc6y6-1.usa-e2.cloudhub.io/orders` with {} assert [
      $.response.status mustEqual 200,
      $.response.body.count mustBeLike (sizeOf($.response.body.items) as String),
      every($.response.body.items.status) mustMatch oneOf(["PENDING", "SHIPPED"]),
      some($.response.body.items.sku) mustEqual "SKU-XML"
    ]
  ]
    
  ]
]
