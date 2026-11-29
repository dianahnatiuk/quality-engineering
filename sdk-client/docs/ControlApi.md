# ControlApi

All URIs are relative to *http://127.0.0.1:9000*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**setResilience**](ControlApi.md#setResilience) | **POST** /control | Увімкнути або вимкнути resilience |


<a id="setResilience"></a>
# **setResilience**
> ControlState setResilience(controlRequest)

Увімкнути або вимкнути resilience

Перемикає поведінку MainService: true означає Retry(3, backoff) + Fallback (стан після), false означає базову поведінку без захисту (стан до). Зверніть увагу: реалізація відповідає 200 і на GET, поточний стан повертається в обох випадках, але контракт описує лише POST.

### Example
```java
// Import classes:
import org.openapitools.client.ApiClient;
import org.openapitools.client.ApiException;
import org.openapitools.client.Configuration;
import org.openapitools.client.models.*;
import org.openapitools.client.api.ControlApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("http://127.0.0.1:9000");

    ControlApi apiInstance = new ControlApi(defaultClient);
    ControlRequest controlRequest = new ControlRequest(); // ControlRequest | 
    try {
      ControlState result = apiInstance.setResilience(controlRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ControlApi#setResilience");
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
| **controlRequest** | [**ControlRequest**](ControlRequest.md)|  | |

### Return type

[**ControlState**](ControlState.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Поточний стан перемикача. |  -  |

