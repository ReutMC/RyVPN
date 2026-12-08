import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ryvpn/ui/browser_signin.dart';

void main() {
  group('FxaWebChannel', () {
    late List<String> replies;
    late List<(String, String)> sessions;
    late FxaWebChannel channel;

    // A message as the injected script posts it: WebView2 hands over a
    // map, Android's channel a JSON string.
    Map<String, Object?> message(String command, [Object? data]) => {
      'kind': 'webchannel',
      'detail': {
        'id': 'account_updates',
        'message': {'messageId': 'm1', 'command': command, 'data': data},
      },
    };

    final first = 'ab' * 32;
    final second = 'cd' * 32;

    setUp(() {
      replies = [];
      sessions = [];
      channel = FxaWebChannel(
        reply: replies.add,
        onSession: (email, token) => sessions.add((email, token)),
      );
    });

    test('answers that no one is signed in, and that linking is fine', () {
      channel.handle(message('fxaccounts:fxa_status'));
      channel.handle(jsonEncode(message('fxaccounts:can_link_account')));
      expect(replies, hasLength(2));
      expect(replies[0], contains('"signedInUser":null'));
      expect(replies[1], contains('{"ok":true}'));
      expect(sessions, isEmpty);
    });

    test('reports the session at once, before any code is entered', () {
      channel.handle(
        message('fxaccounts:login', {
          'email': 'new@example.com',
          'sessionToken': first,
          'verified': false,
          'verificationMethod': 'email-otp',
        }),
      );
      expect(sessions, [('new@example.com', first)]);
    });

    test('reports a session once, and a new one again', () {
      final login = message('fxaccounts:login', {
        'email': 'new@example.com',
        'sessionToken': first,
      });
      channel.handle(login);
      channel.handle(jsonEncode(login));
      expect(sessions, hasLength(1));
      channel.handle(
        message('fxaccounts:login', {
          'email': 'new@example.com',
          'sessionToken': second,
          'verified': true,
        }),
      );
      expect(sessions.map((s) => s.$2), [first, second]);
    });

    test('ignores what is no session', () {
      channel.handle(message('fxaccounts:login', {'sessionToken': 'short'}));
      channel.handle(message('fxaccounts:login', 'not a map'));
      channel.handle('not json');
      channel.handle({'kind': 'other'});
      expect(sessions, isEmpty);
      expect(replies, isEmpty);
    });

    test('the hook installs itself once and names its reply', () {
      final js = FxaWebChannel.hookJs('post(o);');
      expect(js, contains('__ryvpnHooked'));
      expect(js, contains('__ryvpnReply'));
      expect(js, contains('WebChannelMessageToChrome'));
      expect(js, contains('WebChannelMessageToContent'));
      // The guard and its assignment, and nothing else: the hook runs
      // once per page however many times it is injected.
      expect('window.__ryvpnHooked'.allMatches(js), hasLength(2));
      expect('__ryvpnReply ='.allMatches(js), hasLength(1));
    });

    test('the reply runs the page reply function with the answer', () {
      channel.handle(message('fxaccounts:can_link_account'));
      expect(replies.single, startsWith('window.__ryvpnReply('));
      expect(replies.single, contains('"fxaccounts:can_link_account"'));
      expect(replies.single, contains('{"ok":true}'));
    });
  });
}
