import { Controller, Inject } from "@tsed/di";
import { BodyParams, PathParams } from "@tsed/platform-params";
import { Get, Post, Put } from "@tsed/schema";
import { ProductServices } from "src/services/ProductServices.js";
import {Product} from "src/entities/Product.js"
import { MulterOptions } from "@tsed/platform-multer";
import { MultipartFile } from "@tsed/platform-http";


@Controller("/product")
export class ProductController{
    constructor(@Inject(ProductServices) private product:ProductServices){}

    @Get("/")
    getAll(){
        return this.product.getAll()
    }

    @Post("/creat/:id")
    @MulterOptions({dest:"public/products"})
    creat(@PathParams("id") id:number,
     @BodyParams()data:Partial<Product>,
     @MultipartFile("file") file:Express.Multer.File
    
    ){
        return this.product.creatOne(id,data,file)

    }

    @Put("/delete/:id")
    del(@PathParams("id")id:number){
    return this.product.delete(id)
}

}