import { Column, Entity, JoinColumn, ManyToOne, OneToMany, PrimaryGeneratedColumn } from "typeorm";
import { User } from "./User.js";


@Entity()
export class Address{

    @PrimaryGeneratedColumn()
    id:number

    @Column()
    city:string

    @Column()
    street:string

    @ManyToOne(()=>User)
    user:User



}