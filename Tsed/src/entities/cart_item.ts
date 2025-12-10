import { Column, Entity, ManyToOne, OneToMany, PrimaryGeneratedColumn } from "typeorm";
import { Product } from "./Product.js";
import { User } from "./User.js";


@Entity()
export class CartItem {

    @PrimaryGeneratedColumn()
    id:number

    @Column({default:1})//newwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwww
    quantity:number

    @ManyToOne(()=>User)
    user:User

    @ManyToOne(()=>Product,)
    product:Product
}