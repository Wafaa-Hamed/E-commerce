import { Inject, Injectable } from "@tsed/di";
import { Role } from "src/entities/Role.js";
import { ROLE_REPOSITORY } from "src/repositories/RoleRepo.js";
import { Repository } from "typeorm";

@Injectable()

export class RoleServices{
    constructor(@Inject(ROLE_REPOSITORY) private Rolerepo:Repository<Role>){}


    async creat (data:Partial<Role>){
        const role=await this.Rolerepo.create(data)
        return this.Rolerepo.save(role)
    }

    async all(){
        return this.Rolerepo.find()
    }





}