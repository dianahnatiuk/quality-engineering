# HealthApi

All URIs are relative to *http://127.0.0.1:9000*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getHealth**](HealthApi.md#getHealth) | **GET** /api/health | Перевірка готовності |


<a id="getHealth"></a>
# **getHealth**
> Health getHealth()

Перевірка готовності

Перевіряє доступність Pricing Service запитом GET :9001/control з тайм-аутом 300 мс. Повертає 200, якщо залежність доступна, і 503, якщо ні.

### Example
```java
// Import classes:
import org.openapitools.client.ApiClient;
import org.openapitools.client.ApiException;
import org.openapitools.client.Configuration;
import org.openapitools.client.models.*;
import org.openapitools.client.api.HealthApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://127.0.0.1:9000");

    HealthApi apiInstance = new HealthApi(defaultClient);
    try {
      Health result = apiInstance.getHealth();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling HealthApi#getHealth");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**Health**](Health.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Сервіс і залежність працюють. |  -  |
| **503** | Pricing Service недоступний (сервіс працює у деградованому стані). |  -  |

