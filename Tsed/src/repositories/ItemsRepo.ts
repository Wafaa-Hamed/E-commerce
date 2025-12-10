import { DataSource } from "typeorm";
import {MysqlDataSource} from "../datasource/database.js";
import { Role } from "src/entities/Role.js";
import { registerProvider } from "@tsed/di";
import { CartItem } from "src/entities/cart_item.js";


export const ItemsRepository=MysqlDataSource.getRepository(CartItem)
export const ITEMS_REPOSITORY =Symbol.for("ItemsRepository")
export type ITEMS_REPOSITORY= typeof ItemsRepository

registerProvider({
  provide: ITEMS_REPOSITORY,
  useValue: ItemsRepository

});