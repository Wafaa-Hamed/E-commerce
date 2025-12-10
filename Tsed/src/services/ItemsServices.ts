import { Inject, Injectable } from "@tsed/di";
import { NotFound } from "@tsed/exceptions";
import { CartItem } from "src/entities/cart_item.js";
import { Product } from "src/entities/Product.js";
import { Role } from "src/entities/Role.js";
import { User } from "src/entities/User.js";
import { ITEMS_REPOSITORY } from "src/repositories/ItemsRepo.js";
import { Product_REPOSITORY } from "src/repositories/ProductRepo.js";
import { ROLE_REPOSITORY } from "src/repositories/RoleRepo.js";
import { USER_REPOSITORY } from "src/repositories/UserRepository.js";
import { Repository } from "typeorm";

@Injectable()

export class ItemsServices{
    constructor(@Inject(ITEMS_REPOSITORY) private Itemsrepo:Repository<CartItem>,
                @Inject(USER_REPOSITORY) private userRepo :Repository<User>,
                @Inject(Product_REPOSITORY) private productRepo:Repository<Product>
                
            ){}


    async creat(id:number,data:{productId:number}){
        const user = await this.userRepo.findOneBy({id})
        if(!user){
            throw new NotFound("")
        }
        const product= await this.productRepo.findOneBy({id:data.productId})
        if(!product){
            throw new NotFound("")

        }
        const item=await this.Itemsrepo.create({
            ...data,
            user:user,
            product:product
        })
        return this.Itemsrepo.save(item)
    }


    async get (){
        return this.Itemsrepo.find({relations:["product","user"]})
    }
    
    async remove(id:number){
        const item = await this.Itemsrepo.findOneBy({id})
        if(!item){
            throw new NotFound("")
        }else{
            return this.Itemsrepo.remove(item);
        }
    }

    async getOneByID(id: number){
        const user = await this.userRepo.findOneBy({id})
        if(!user){
            throw new NotFound("")
        }
        return this.Itemsrepo.createQueryBuilder("item").leftJoinAndSelect("item.product","product").where("item.userId = :id", { id }).getMany()



    }
  

    async update(id:number,data :Partial<CartItem>){
        const item = await this.Itemsrepo.findOneBy({ id });
        if(!item){
            throw new NotFound("");
        }

        const updatedData:Partial<CartItem>={...data};//"أنشئ كائن جديد اسمه updatedData من نوع جزئي من CartItem، وخذ كل الخصائص الموجودة في data وانسخها بداخله.
        await this.Itemsrepo.update(id,updatedData);
        return await this.Itemsrepo.findOne({where:{id},relations:["product"]})



    }
    





}