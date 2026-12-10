import { http } from "../client";
import { endpoints } from "../endpoints";
import { unwrapHrmData } from "../hrmApi";

export type BankAccountType = "CHECKING" | "SAVINGS";

export type BankAccount = {
  id: string;
  bankName: string;
  accountName: string;
  accountType?: BankAccountType;
  nickname?: string | null;
  accountNumberMasked?: string;
  routingNumberMasked?: string;
  currency?: string;
  isDefault?: boolean;
  tokenRef?: string;
};

export type BankCard = {
  id: string;
  cardholderName: string;
  brand?: string;
  lastFour?: string;
  expiryMonth?: number;
  expiryYear?: number;
  isDefault?: boolean;
  tokenRef?: string;
};

export type BankAccountCreate = {
  bankName: string;
  accountName: string;
  routingNumber: string;
  accountNumber: string;
  accountType: BankAccountType;
  currency?: string;
  nickname?: string;
  isDefault?: boolean;
};

export type BankCardCreate = {
  cardholderName: string;
  cardNumber: string;
  expiryMonth: number;
  expiryYear: number;
  cvv?: string;
  isDefault?: boolean;
};

export async function listBankAccounts(): Promise<BankAccount[]> {
  const res = await http.get(endpoints.bankAccounts.list);
  return unwrapHrmData<BankAccount[]>(res.data);
}

export async function createBankAccount(body: BankAccountCreate): Promise<BankAccount> {
  const res = await http.post(endpoints.bankAccounts.create, body);
  return unwrapHrmData<BankAccount>(res.data);
}

export async function deleteBankAccount(id: string): Promise<void> {
  await http.delete(endpoints.bankAccounts.delete(id));
}

export async function listBankCards(): Promise<BankCard[]> {
  const res = await http.get(endpoints.bankCards.list);
  return unwrapHrmData<BankCard[]>(res.data);
}

export async function createBankCard(body: BankCardCreate): Promise<BankCard> {
  const res = await http.post(endpoints.bankCards.create, body);
  return unwrapHrmData<BankCard>(res.data);
}

export async function deleteBankCard(id: string): Promise<void> {
  await http.delete(endpoints.bankCards.delete(id));
}

export async function lookupRouting(routing: string): Promise<{ bankName?: string } | null> {
  const res = await http.get(endpoints.bankRouting.lookup(routing));
  const data = unwrapHrmData<{ bankName?: string } | null>(res.data);
  return data ?? null;
}
