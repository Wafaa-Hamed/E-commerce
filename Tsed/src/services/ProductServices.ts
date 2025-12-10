import { Inject, Injectable } from "@tsed/di";
import { Product } from "src/entities/Product.js";
import { Product_REPOSITORY } from "src/repositories/ProductRepo.js";
import{Category_REPOSITORY} from"src/repositories/CategoriesRepo.js"
import { Repository } from "typeorm";
import { Category } from "src/entities/Categories.js";
import { info, log } from "console";
import { NotFound } from "@tsed/exceptions";
import { number } from "@tsed/schema";


@Injectable()
export class ProductServices{
    constructor(@Inject(Product_REPOSITORY) private productRepo:Repository<Product>,
    @Inject(Category_REPOSITORY) private categoryRepo:Repository<Category>

){}

    async  getAll (){
        return this.productRepo.createQueryBuilder('product').leftJoinAndSelect('product.category','category').getMany()

        // return this.productRepo.find({relations:["category"]})
    }

    async creatOne (id:number,data:Partial<Product>,file:Express.Multer.File){
        const category = await this.categoryRepo.findOneBy({id})
        if(!category){
            throw new NotFound("this category dosent exist")
        }
        
        const one=await this.productRepo.create({
            ...data,
            url:`public/products/${file.filename}`,
            category:category
        })
        return this.productRepo.save(one)
    }

    async delete(id:number){
        return this.productRepo.delete(id)

    }


}