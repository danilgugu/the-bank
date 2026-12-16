# The Bank

A social network built around play money. Users send each other money that isn't real, with notes, as a new way to interact and joke around. Underneath it is a real bank: the books always balance.

## People and identity

**User**:
A person who signs up and logs in to The Bank.
_Avoid_: Customer, client, member

**Handle**:
A User's unique public name (e.g. `@bob`), chosen at signup and used to address them as a recipient.
_Avoid_: Username, nickname, tag

## Money and balances

**Currency**:
A unit of money that Accounts are denominated in, such as USD.
_Avoid_: Coin, token

**Account**:
A balance in exactly one Currency, owned by a User or by the system. A User has at most one Account per Currency.
_Avoid_: Wallet, sub-account, ledger account

**Overdraft Limit**:
How far below zero a User's Account balance may go. Each Account has its own limit.
_Avoid_: Credit limit, floor, minimum balance

**Overdraft Request**:
A User's request for a different Overdraft Limit, which an operator or an automatic rule grants or declines.
_Avoid_: Credit application, loan request

**Mint Account**:
The system Account per Currency that money is issued from. It has no Overdraft Limit, and its balance is the negative of all money ever issued in that Currency.
_Avoid_: Treasury, reserve, the bank

## Movements of money

**Transfer**:
A User's instruction to move a positive amount from their Account to a different User's Account in the same Currency.
_Avoid_: Payment, transaction, send

**Failed Transfer**:
A Transfer that was refused, for example because it would breach the sender's Overdraft Limit. It keeps its reason and never produces an Entry.
_Avoid_: Declined payment, rejected transaction

**Note**:
An optional short text a sender attaches to a Transfer, visible to both Users.
_Avoid_: Memo, comment, description, message

**Entry**:
An immutable bookkeeping record of one movement of money, made of Postings that sum to zero per Currency.
_Avoid_: Transaction, journal record, ledger record

**Posting**:
A single signed amount applied to one Account within an Entry.
_Avoid_: Line, leg, movement

**Issuance**:
An Entry that creates money by moving it from the Mint Account to a User's Account, such as the welcome bonus.
_Avoid_: Deposit, top-up, grant

**Reversal**:
An Entry that exactly mirrors an earlier Entry to undo it. The original Entry is never changed.
_Avoid_: Refund, rollback, cancellation

**Activity**:
What a User sees as their history: every Entry that touched their Account, plus their own Failed Transfers.
_Avoid_: Statement, transactions, feed, history

## Conversations

**Conversation**:
The single shared timeline between two Users, showing their Transfers (with any Notes) and Messages in time order. It begins with the first Transfer between them.
_Avoid_: Chat, thread, dialog, DM

**Message**:
Plain text one User sends another inside an existing Conversation, with no money attached.
_Avoid_: Note, chat message, DM
