import { Entity , Column, PrimaryGeneratedColumn,OneToMany, ManyToOne, JoinColumn, ManyToMany, JoinTable, BeforeInsert } from "typeorm";
import { Role } from "./Role.js";

@Entity()
export class User{
        @PrimaryGeneratedColumn()
        id:number

        @Column()
        name:string

        @Column()
        email:string 

        @Column()
        password:string

        @Column({default:"assets/images/default-profile.jpg"})
        url:string
        
        @ManyToOne(()=>Role)
        role:Role

        @Column({ default: false })
        isVerified: boolean;

        


}