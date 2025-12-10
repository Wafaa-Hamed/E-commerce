import { Entity, PrimaryGeneratedColumn, ManyToOne, OneToMany } from "typeorm";
import { User } from "./User.js";
import { OrderItems } from "./Order_Items.js";

@Entity()
export class Order {
  @PrimaryGeneratedColumn()
  id: number;

  @ManyToOne(() => User)
  user: User;

  @OneToMany(() => OrderItems, (orderItem) => orderItem.order, { cascade: true })
  orderItems: OrderItems[];
}
