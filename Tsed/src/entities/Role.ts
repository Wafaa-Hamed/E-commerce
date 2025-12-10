import { Column, ManyToOne, OneToMany, PrimaryGeneratedColumn ,Entity} from "typeorm";


@Entity()
export class Role{
    @PrimaryGeneratedColumn()
    id:number

    @Column({default:"user"})
    name:string

}