import { Controller, Inject } from "@tsed/di";
import { MulterOptions, MultipartFile } from "@tsed/platform-multer";
import { BodyParams, PathParams } from "@tsed/platform-params";
import { Get, Integer, Post, Put } from "@tsed/schema";
import { Category } from "src/entities/Categories.js";
import { CategoriesServices } from "src/services/CategoriesServices.js";


@Controller("/category")
 export class CategoryController{
    constructor(@Inject(CategoriesServices) private category :CategoriesServices ){}

    @Get("/")
    getAll(){
        return this.category.getAll()
    }

    @Post("/creat")
    @MulterOptions({dest:"public/categories"})
    creatone(
        @MultipartFile("file")file:Express.Multer.File,
        @BodyParams() data:Partial<Category>){
        return this.category.creatOne(data,file)
    }

    @Put("/update/:id")
    update(@PathParams("id") id:number,  @BodyParams() data:Partial<Category>){
        return this.category.updateOne(id,data)
    } 


    // @Get("/all")
    // findByid(){
    //     return this.category.getAll()
    // }

    





 }