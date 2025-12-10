import { Column, Entity, ManyToOne, PrimaryGeneratedColumn } from "typeorm";
import { User } from "./User.js";

@Entity()
export class AuthEntity{
    @PrimaryGeneratedColumn()
    id:number;

    @Column()
    type:string;

    @Column({nullable:true})
    email:string;
    

    @Column({nullable:true})
    password:string;
    
    @Column({nullable:true})
    token:string;

    @ManyToOne(()=>User)
    user:User;
}