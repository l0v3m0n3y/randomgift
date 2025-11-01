import asyncdispatch, httpclient, json, strutils

const api = "https://idwyjbqan6cqi.mediwall.org/api"
var token:string =""
var headers = newHttpHeaders({
    "Connection": "keep-alive",
    "Host": "idwyjbqan6cqi.mediwall.org",
    "Content-Type": "application/json",
    "accept": "application/json, text/plain, */*"
  })

proc auth*(initData:string): Future[void] {.async.} =
  token=initData

proc get_me*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"user_data":token}
    let response = await client.post(api & "/getMe",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_balance*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"user_data":token}
    let response = await client.post(api & "/getBalance",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_randomizers*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"user_data":token}
    let response = await client.post(api & "/getRandomizers",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc my_gifts*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"user_data":token}
    let response = await client.post(api & "/myGifts",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc confirm_tos*(): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"user_data":token}
    let response = await client.post(api & "/confirmTos",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc start_play*(id:int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"id":id,"user_data":token}
    let response = await client.post(api & "/play",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_my_place*(spinPrice:int,region:int=1): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"spinPrice":spinPrice,"region":region,"user_data":token}
    let response = await client.post(api & "/myPlace",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_lotteries*(page:int=1,lot_type:int=1): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"page":page,"type":lot_type,"user_data":token}
    let response = await client.post(api & "/getLotteries",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_history*(page:int=1): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  try:
    client.headers = headers
    let json = %*{"page":page,"user_data":token}
    let response = await client.post(api & "/getHistory",body= $json)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
