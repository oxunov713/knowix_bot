# Knowix Bot

Telegram bot that turns a file of test questions into a quiz you can take right in the chat.

Teachers and students usually keep tests in Word files, numbered however they like: "1)", "1.", answers marked with `*` or `+`, extra blank lines everywhere. You send that file to the bot, it works out the questions and correct answers, and then asks them one by one as Telegram quiz polls with a score at the end.

## What it does

- Reads `.txt` and `.docx` files
- Cleans up messy formatting first, then parses questions with a small state machine. That turned out much more reliable than regexes on real files.
- Runs the quiz as native Telegram quiz polls, keeps the score, shows results
- Saves quizzes and results in Supabase. `/share` gives a quiz a code, so others can take the same quiz
- Picks up unfinished quizzes after a restart

## Stack

Dart, [televerse](https://pub.dev/packages/televerse) for the Telegram Bot API, Supabase (Postgres), `docx_to_text`. Ships as a Docker image built with `dart compile exe`.

## Structure

```
lib/
  bin/knowix_bot.dart     entry point, reads config from the environment
  bot.dart                wires handlers together
  handlers/               messages, poll answers, sharing
  services/               file text extraction, normalizer, parser, quiz sessions, Supabase
  models/                 quiz, question, session
```

## Running

```bash
cp .env.example .env       # bot token from @BotFather, Supabase URL and anon key
set -a && . ./.env && set +a
dart run lib/bin/knowix_bot.dart
```

With Docker:

```bash
docker build -t knowix-bot .
docker run --env-file .env knowix-bot
```
