# When to mock

Mock only at **system boundaries**:

- External APIs (payments, email)
- Databases, when a test database isn't practical
- Time and randomness
- The file system, sometimes

Don't mock your own classes or modules, internal collaborators, or anything you control.

Prefer a **fake** to a mock: an in-memory stand-in that behaves like the boundary and that the test can read from. A test then asserts on what the system did (the mail the fake mailer holds), not on which calls it made. If the repo already has a fake for the boundary, use it.

## Designing for it

**Pass dependencies in** rather than creating them inside:

```typescript
// Easy to fake
function processPayment(order, paymentClient) {
  return paymentClient.charge(order.total);
}

// Hard to fake
function processPayment(order) {
  const client = new StripeClient(process.env.STRIPE_KEY);
  return client.charge(order.total);
}
```

**Give each external operation its own function** instead of one generic fetcher with branches inside:

```typescript
// GOOD: each function returns one shape
const api = {
  getUser: (id) => fetch(`/users/${id}`),
  createOrder: (data) => fetch("/orders", { method: "POST", body: data }),
};

// BAD: the fake needs conditional logic
const api = {
  fetch: (endpoint, options) => fetch(endpoint, options),
};
```

Then each fake returns one specific shape, test setup has no conditionals, and it is clear which operations a test uses.
