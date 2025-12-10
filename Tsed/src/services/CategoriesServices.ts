import { Inject, Injectable } from "@tsed/di";
import { Produces } from "@tsed/schema";
import { Category } from "src/entities/Categories.js";
import { Category_REPOSITORY } from "src/repositories/CategoriesRepo.js";
import { Repository } from "typeorm";


@Injectable()
export class CategoriesServices{
    constructor(@Inject(Category_REPOSITORY) private categoryRepo:Repository<Category>,
){}


    async creatOne(data:Partial<Category>,file:Express.Multer.File){
        const one=await this.categoryRepo.create({...data, url:`public/categories/${file.filename}`});
        return this.categoryRepo.save(one)
    }

    async deleteOne (id:number){
        return this.categoryRepo.delete(id)
    }

    async updateOne(id:number,data:Partial<Category>){
        return this.categoryRepo.update(id,data)
    }

    async getAll(){
        return this.categoryRepo.find({relations:['products']})

//         const categories=await this.categoryRepo.find()
//         return categories.map((element)=>
//         {
//            id: element.id,
//           name: element.name,
//   products: element.products

//         })
    }

    async gett(){
        return this.categoryRepo.find()

    }


}