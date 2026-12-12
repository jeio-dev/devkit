export type Mail = { to: string; subject: string; text: string };

export interface Mailer {
  send(mail: Mail): Promise<void>;
}

/** Production mailer. Replace the transport when the SMTP provider is chosen. */
export class ConsoleMailer implements Mailer {
  async send(mail: Mail) {
    console.log(`[mail] to=${mail.to} subject=${mail.subject}`);
  }
}

/** Test mailer: keeps every message so tests can inspect it. */
export class FakeMailer implements Mailer {
  sent: Mail[] = [];

  async send(mail: Mail) {
    this.sent.push(mail);
  }
}
