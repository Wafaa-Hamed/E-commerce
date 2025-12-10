import {Injectable} from "@tsed/di";
import {DataSource} from "typeorm";
import {registerProvider} from "@tsed/di";

import {MysqlDataSource} from "../datasource/database.js";
import { Product } from "src/entities/Product.js";

export const ProductRepository = MysqlDataSource.getRepository(Product);
export const Product_REPOSITORY = Symbol.for("ProductRepository");
export type Product_REPOSITORY = typeof ProductRepository;

registerProvider({
  provide: Product_REPOSITORY,
  useValue: ProductRepository
});