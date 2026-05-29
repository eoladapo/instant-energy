import { BadRequestException, HttpException, HttpStatus } from '@nestjs/common';
import axios, { AxiosRequestConfig } from 'axios';
import { HttpClient } from './httpclient.interface';

export class AxiosHttpClient implements HttpClient {
  /**
   * Make a GET request to the specified URL with optional headers.
   *
   * @param url - The URL to send the GET request to.
   * @param config - An object containing request configuration options (e.g., headers).
   * @returns The response data from the API.
   */
  async Get(url: string, config: AxiosRequestConfig = {}) {
    try {
      const response = await axios.get(url, config);
      return {
        data: response.data,
      };
    } catch (error) {
      if (error.response) {
        // The request was made and the server responded with a status code
        const responseData = error.response.data;
        console.log(responseData); // Access the error response data
        throw new HttpException(
          {
            data: responseData,
          },
          HttpStatus.BAD_REQUEST, // 400 status code
        );
      } else {
        // Handle other types of errors (e.g., network errors)
        console.error(error.message);
        throw new BadRequestException((error as Error).message);
        // Handle the error as needed in your application
      }
    }
  }

  /**
   * Make a POST request to the specified URL with optional headers and data.
   *
   * @param url - The URL to send the POST request to.
   * @param config - An object containing request configuration options (e.g., headers).
   * @param data - The data to include in the request body.
   * @returns The response data from the API.
   */
  async Post(url: string, config: AxiosRequestConfig = {}, data: any = null) {
    try {
      const response = await axios.post(url, data, config);
      return {
        data: response.data,
      };
    } catch (error) {
      if (error.response) {
        // The request was made and the server responded with a status code
        const responseData = error.response.data;
        console.log(responseData); // Access the error response data
        throw new HttpException(
          {
            data: responseData,
          },
          HttpStatus.BAD_REQUEST, // 400 status code
        );
      } else {
        // Handle other types of errors (e.g., network errors)
        console.error(error.message);
        throw new BadRequestException((error as Error).message);
        // Handle the error as needed in your application
      }
    }
  }
}
