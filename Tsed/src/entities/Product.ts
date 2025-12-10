import { ManyToOne, PrimaryGeneratedColumn ,Column,Entity, JoinColumn, ManyToMany} from "typeorm";
import { Category } from "./Categories.js";
import { Order } from "./Order.js";


@Entity()
export class Product{
    @PrimaryGeneratedColumn()
    id:number

    @Column()
    name:string

    @Column()
    price:number

    @Column()
    url :string


    @ManyToOne(()=>Category,(category)=>category.products)
    
    category:Category

    // @ManyToMany(()=>Order,(order)=>order.products)
    // orders:Order[]

}