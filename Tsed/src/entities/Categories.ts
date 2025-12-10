import { Column, Entity, OneToMany, PrimaryGeneratedColumn } from "typeorm";
import { Product } from "./Product.js";


@Entity()
export class Category{
    @PrimaryGeneratedColumn()
    id:number

    @Column()
    name:string

    @Column()
    url:string

    @OneToMany(() => Product, (product) => product.category)
  products: Product[];

}