import { DataSource } from "typeorm";
import {MysqlDataSource} from "../datasource/database.js";
import { Role } from "src/entities/Role.js";
import { registerProvider } from "@tsed/di";
import { CartItem } from "src/entities/cart_item.js";
import { OrderItems } from "src/entities/Order_Items.js";


export const OrderItemsRepository=MysqlDataSource.getRepository(OrderItems)
export const ORDERITEMS_REPOSITORY =Symbol.for("OrderItemsRepository")
export type ORDERITEMS_REPOSITORY= typeof OrderItemsRepository

registerProvider({
  provide: ORDERITEMS_REPOSITORY,
  useValue: OrderItemsRepository

});