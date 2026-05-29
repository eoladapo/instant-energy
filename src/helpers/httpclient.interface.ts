import { AxiosRequestConfig } from 'axios';

export interface HttpClient {
  Get(url: string, config: AxiosRequestConfig);

  Post(url: string, config: AxiosRequestConfig);
}
