
import {registerProvider} from "@tsed/di";

import {MysqlDataSource} from "../datasource/database.js";
import { Order } from "src/entities/Order.js";

export const OrderRepository = MysqlDataSource.getRepository(Order);
export const ORDER_REPOSITORY = Symbol.for("OrderRepository");
export type ORDER_REPOSITORY = typeof OrderRepository;

registerProvider({
  provide: ORDER_REPOSITORY,
  useValue: OrderRepository
});