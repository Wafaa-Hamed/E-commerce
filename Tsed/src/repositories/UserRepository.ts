import {Injectable} from "@tsed/di";
import {DataSource} from "typeorm";
import {registerProvider} from "@tsed/di";

import {MysqlDataSource} from "../datasource/database.js";
import {User} from "../entities/User.js";

export const UserRepository = MysqlDataSource.getRepository(User);
export const USER_REPOSITORY = Symbol.for("UserRepository");
export type USER_REPOSITORY = typeof UserRepository;

registerProvider({
  provide: USER_REPOSITORY,
  useValue: UserRepository
});