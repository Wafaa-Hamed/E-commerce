import { MysqlDataSource } from "src/datasource/database.js";
import { Category } from "src/entities/Categories.js";
import {Repository} from "typeorm"
import {registerProvider} from "@tsed/di";


export const CategoriesRepository = MysqlDataSource.getRepository(Category);
export const Category_REPOSITORY =Symbol.for("CategoriesRepository");
export type Category_REPOSITORY=typeof CategoriesRepository;

registerProvider({
  provide: Category_REPOSITORY,
  useValue: CategoriesRepository
});