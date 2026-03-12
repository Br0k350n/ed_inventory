import { Slot } from './slot';

export enum InventoryType {
  PLAYER = 'player',
  SECRETPOCKET = 'secretpocket',
  SHOP = 'shop',
  CONTAINER = 'container',
  CRAFTING = 'crafting',
}

export type Inventory = {
  id: string;
  type: string;
  slots: number;
  items: Slot[];
  maxWeight?: number;
  label?: string;
  groups?: Record<string, number>;
  isGangMember?: boolean;
};
