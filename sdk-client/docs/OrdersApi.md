# OrdersApi

All URIs are relative to *http://127.0.0.1:9000*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getOrderPrice**](OrdersApi.md#getOrderPrice) | **GET** /api/order/{id} | Отримати ціну товару для замовлення |


<a id="getOrderPrice"></a>
# **getOrderPrice**
> OrderPrice getOrderPrice(id)

Отримати ціну товару для замовлення

Повертає ціну товару, отриману від Pricing Service. Коли resilience увімкнено, виклик повторюється до 3 разів із затримкою (backoff), а після вичерпання спроб повертається резервна ціна з ознакою degraded&#x3D;true та кодом 200. Коли resilience вимкнено, збій залежності передається клієнту як помилка. Реалізація не перевіряє HTTP-метод, але контракт описує лише GET.

### Example
```java
// Import classes:
import org.openapitools.client.ApiClient;
import org.openapitools.client.ApiException;
import org.openapitools.client.Configuration;
import org.openapitools.client.models.*;
import org.openapitools.client.api.OrdersApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://127.0.0.1:9000");

    OrdersApi apiInstance = new OrdersApi(defaultClient);
    String id = "42"; // String | Ідентифікатор замовлення (товару), останній сегмент шляху.
    try {
      OrderPrice result = apiInstance.getOrderPrice(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling OrdersApi#getOrderPrice");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **id** | **String**| Ідентифікатор замовлення (товару), останній сегмент шляху. | |

### Return type

[**OrderPrice**](OrderPrice.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ціну отримано (можливо з резервним значенням, дивіться поле degraded). |  -  |
| **5XX** | Збій залежності без резервного значення. Конкретний код береться з CallResult.statusCode (уточнити за кодом і зафіксувати в звіті). |  -  |

