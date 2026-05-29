import { InjectQueue } from '@nestjs/bull';
import { Injectable } from '@nestjs/common';
import { Queue } from 'bull';
/* The EmailService class is responsible for sending emails, either immediately or by adding them to a
queue for later processing. */

@Injectable()
export class EmailService {
  constructor(
    @InjectQueue('email')
    private emailQueue: Queue, //    private mailerService: MailerService
  ) {}

  /**
   * The function `sendQueuedEmail` adds an email job to a queue and returns the job ID.
   * @param {any} data - The `data` parameter is of type `any`, which means it can accept any data type.
   * It is used to pass the necessary information for sending an email, such as the recipient's email
   * address, subject, body, etc.
   * @returns an object with a property "jobId" which is the id of the job that was added to the email
   * queue.
   */
  async sendQueuedEmail(data: any): Promise<{ jobId: number | string }> {
    const job = await this.emailQueue.add(data);
    console.log(`Job with id ${job.id} added to the email queue`);
    return { jobId: job.id };
  }

  /**
   * The function `sendEmail` sends an email with the specified email content, template, recipient
   * email address, and title.
   * @param {any} emailContent - The email content that you want to send. It can be any type of data,
   * such as a string, object, or array.
   * @param {string} template - The "template" parameter is a string that represents the email template
   * to be used for the email content. It could be the name or identifier of a specific template file
   * or a reference to a template stored in a database or external service.
   * @param {string} email - The `email` parameter is the recipient's email address.
   * @param {string} title - The "title" parameter is the subject of the email. It represents the title
   * or subject line that will be displayed in the recipient's email client.
   */
  async sendEmail(
    emailContent: any,
    template: string,
    email: string,
    title: string,
  ): Promise<void> {
    await this.sendQueuedEmail({
      to: email,
      from: process.env.MAIL_FROM_ADDRESS,
      subject: title,
      template: template, // Use the created email template
      context: {
        data: emailContent,
      },
    });
  }

  async sendAdminActivationEmail(
    email: string,
    firstname: string,
    temp_password: string,
  ) {
    const emailContent = {
      firstname,
      temp_password,
    };

    await this.sendEmail(
      emailContent,
      'adminInfo',
      email,
      'Account Activation',
    );
  }

  async sendMerchantActivationEmail(
    email: string,
    firstname: string,
    temp_password: string,
  ) {
    const emailContent = {
      firstname,
      temp_password,
    };

    await this.sendEmail(
      emailContent,
      'merchantInfo',
      email,
      'Account Activation',
    );
  }

  async sendUserActivationEmail(
    email: string,
    firstname: string,
    temp_password: string,
  ) {
    const emailContent = {
      firstname,
      temp_password,
    };

    await this.sendEmail(emailContent, 'userInfo', email, 'Account Activation');
  }

  async sendEmailConfirmationCode(
    email: string,
    firstname: string,
    code: number,
  ) {
    const emailContent = {
      firstname: firstname,
      code: code,
    };

    await this.sendEmail(
      emailContent,
      'emailCode',
      email,
      'Confirm Your Email',
    );
  }

  async sendPasswordResetCode(email: string, firstname: string, code: number) {
    const emailContent = {
      firstname: firstname,
      code: code,
    };

    await this.sendEmail(
      emailContent,
      'passwordCode',
      email,
      'Password Reset Code',
    );
  }

  async sendPinResetCode(email: string, firstname: string, code: number) {
    const emailContent = {
      firstname: firstname,
      code: code,
    };

    await this.sendEmail(emailContent, 'pinCode', email, 'Pin Reset Code');
  }

  async sendPasswordResetSuccess(email: string, firstname: string) {
    const emailContent = {
      firstname: firstname,
    };

    await this.sendEmail(
      emailContent,
      'passwordSuccessful',
      email,
      'Password Reset Successful',
    );
  }

  async sendPinResetSuccess(email: string, firstname: string) {
    const emailContent = {
      firstname: firstname,
    };

    await this.sendEmail(
      emailContent,
      'pinResetSuccess',
      email,
      'Pin Reset Successful',
    );
  }

  async sendEmailVerifiedSuccess(email: string, firstname: string) {
    const emailContent = {
      firstname: firstname,
    };

    await this.sendEmail(
      emailContent,
      'verifyEmailSuccess',
      email,
      'Email Verified Successfully',
    );
  }
}
