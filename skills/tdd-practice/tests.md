# Good and bad tests

## Good tests

A good test reads like the scenario it checks, goes through the public interface, and survives a refactor. It describes what the caller sees, not how the code does it.

Here is an acceptance test named after the scenario "A known email is sent a reset link":

```typescript
test("A known email is sent a reset link", async () => {
  const d = deps();
  await signUp(d, "ana@example.com", "correct horse");
  d.mailer.sent = [];

  await requestReset(d, "ana@example.com");

  expect(d.mailer.sent).toEqual([
    expect.objectContaining({ to: "ana@example.com", subject: "Reset your Acme password" }),
  ]);
});
```

Given sets up through the seam's own functions, When calls one, Then reads what a caller can observe: the mail the fake mailer holds.

## Implementation-coupled tests

These break when you refactor, though behaviour hasn't changed.

```typescript
// BAD: checks how, not what
test("requestReset calls mailer.send", async () => {
  const send = vi.spyOn(mailer, "send");
  await requestReset(d, "ana@example.com");
  expect(send).toHaveBeenCalledTimes(1);
});
```

Red flags: mocks of your own collaborators, tests of private methods, assertions on call counts or order, a test name that describes how.

Verify through the interface, not around it:

```typescript
// BAD: reads the store behind the interface's back
test("signUp saves the user", async () => {
  await signUp(d, "ana@example.com", "correct horse");
  expect(d.users.rows).toHaveLength(1);
});

// GOOD: uses the interface
test("A new account can sign in", async () => {
  await signUp(d, "ana@example.com", "correct horse");
  expect(await signIn(d, "ana@example.com", "correct horse")).toMatchObject({ ok: true });
});
```

## Tautological tests

The expected value restates the code, so the test passes by construction and can never disagree with it. The same goes for copying the actual output into the expected value.

```typescript
// BAD: recomputes the answer the way the code does
const expected = items.reduce((sum, i) => sum + i.price, 0);
expect(calculateTotal(items)).toBe(expected);

// GOOD: an independent literal, worked out by hand
expect(calculateTotal([{ price: 10 }, { price: 5 }])).toBe(15);
```
