import { NativeModules, Platform } from 'react-native';
import { MatomoTracker } from '../index';

jest.mock('react-native', () => ({
  NativeModules: {
    ReactNativeMatomo: {
      initialize: jest.fn(),
      setUserId: jest.fn(),
      getUserId: jest.fn(),
    },
  },
  Platform: { OS: 'ios', select: () => '' },
}));

const bridge = NativeModules.ReactNativeMatomo;
const url = 'https://analytics.example.org/matomo.php';

afterEach(() => {
  jest.restoreAllMocks();
  jest.clearAllMocks();
});

it('passes the instance, site ID and queue choice to iOS', async () => {
  const tracker = new MatomoTracker('store');
  await tracker.initialize(url, 42, true);

  expect(bridge.initialize).toHaveBeenCalledWith('store', url, 42, true);
});

it('omits the iOS queue argument on Android', async () => {
  jest.replaceProperty(Platform, 'OS', 'android');
  await new MatomoTracker().initialize(url, 42, true);

  expect(bridge.initialize).toHaveBeenCalledWith('default', url, 42);
});

it('keeps the user ID methods scoped to the same tracker', async () => {
  const tracker = new MatomoTracker('store');
  bridge.getUserId.mockResolvedValueOnce('user-1');

  await tracker.setUserId('user-1');
  await expect(tracker.getUserId()).resolves.toBe('user-1');
  expect(bridge.setUserId).toHaveBeenCalledWith('store', 'user-1');
  expect(bridge.getUserId).toHaveBeenCalledWith('store');
});
