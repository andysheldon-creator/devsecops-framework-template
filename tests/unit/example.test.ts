import { main } from '../../src/index';

/**
 * Unit tests for the framework template.
 * Demonstrates conventions: describe blocks, clear test names, AAA pattern.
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

describe('main()', () => {
  it('should log initialization message', () => {
    const consoleSpy = jest.spyOn(console, 'log').mockImplementation();

    main();

    expect(consoleSpy).toHaveBeenCalledWith('Framework template initialized');
    consoleSpy.mockRestore();
  });
});
