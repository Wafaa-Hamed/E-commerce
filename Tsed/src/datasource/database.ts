import {registerProvider} from "@tsed/di";
import {DataSource} from "typeorm";
import {Logger} from "@tsed/logger";
import { User } from "../entities/User.js";
import { Role } from "../entities/Role.js";
import { Product } from "../entities/Product.js";
import { Category } from "../entities/Categories.js";
import { CartItem } from "../entities/cart_item.js";
import { Address } from "../entities/Address.js";
import { Order } from "../entities/Order.js";
import { OrderItems } from "src/entities/Order_Items.js";


export const MYSQL_DATA_SOURCE = Symbol.for("MySqlDataSource");
export const MysqlDataSource = new DataSource({
  
  type: "mariadb",
  entities: [User,Role,Product,Category,CartItem,Address,Order,OrderItems], // add this to discover typeorm model
  host: "localhost",
  port: 3307,
  username: "root",
  password: "123456",
  database: "E-commerce",
  logging:true,
  synchronize:false
});

registerProvider<DataSource>({
  provide: MYSQL_DATA_SOURCE,
  type: "typeorm:datasource",
  deps: [Logger],
  async useAsyncFactory(logger: Logger) {
    await MysqlDataSource.initialize();

    logger.info("connect to Mariadb");

    return MysqlDataSource;
  },
  hooks: {
    $onDestroy(dataSource) {
      return dataSource.isInitialized && dataSource.close();
    }
  }
});

// duka filu xgaf cxnr