import { DataSource } from "typeorm";
import {MysqlDataSource} from "../datasource/database.js";
import { Role } from "src/entities/Role.js";
import { registerProvider } from "@tsed/di";


export const RoleRepository=MysqlDataSource.getRepository(Role)
export const ROLE_REPOSITORY =Symbol.for("RoleRepository")
export type ROLE_REPOSITORY= typeof RoleRepository

registerProvider({
  provide: ROLE_REPOSITORY,
  useValue: RoleRepository

});