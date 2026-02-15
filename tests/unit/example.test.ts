/**
 * Example unit test to validate the framework setup.
 * Replace with your actual tests. This file serves as a template
 * showing conventions: describe blocks, clear test names, AAA pattern.
 */
describe('Framework Setup', () => {
  it('should pass a basic assertion', () => {
    // Arrange
    const expected = 2;

    // Act
    const result = 1 + 1;

    // Assert
    expect(result).toBe(expected);
  });

  it('should handle async operations', async () => {
    const fetchData = (): Promise<string> =>
      new Promise((resolve) => setTimeout(() => resolve('data'), 100));

    const result = await fetchData();
    expect(result).toBe('data');
  });
});
