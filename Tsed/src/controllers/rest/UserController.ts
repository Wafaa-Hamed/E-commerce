import { Controller, Inject } from "@tsed/di";
import { MulterOptions, MultipartFile, Req } from "@tsed/platform-http";
import { Middleware, Use } from "@tsed/platform-middlewares";
import { BodyParams, PathParams } from "@tsed/platform-params";
import { email, Get, Integer, Post, Put, string } from "@tsed/schema";
import multer from "multer";
import { User } from "src/entities/User.js";
import { AuthMiddleware } from "src/middlewares/middleware.js";
import { AuthMiddleware2 } from "src/middlewares/middleware2.js";
import { UserServices } from "src/services/UserServices.js";


@Controller("/user")
 export class UserController{
    constructor(@Inject(UserServices) private userservice :UserServices ){}

    @Post("/signup")
    signUp(@BodyParams()data: Partial<User>){
        return this.userservice.signUp(data)
    }

    @Post("/verfiy")
    @Use(AuthMiddleware)
    verfiy(@Req() req:Req,@BodyParams("code")code:string ){
       let data=req.user.data
    //    let code= req.body.code
        return this.userservice.verfiy(data,code)
    }

    @Post("/login")
    login(@BodyParams("email")email:string,@BodyParams("password")password:string){
        return this.userservice.login(email,password)
    }




    @Get("/")
    getAll(){
        return this.userservice.findAll()
    }

    @Post("/create")
    // @Use(AuthMiddleware)
    creatone(@BodyParams() user:Partial<User>){
        return this.userservice.creatOne(user)
    }

    @Put("/update")
    @Use(AuthMiddleware2)
    @MulterOptions({dest:"public/profilePage"})
    
    update(@Req() req:Req ,  @BodyParams() user:Partial<User>, @MultipartFile("file")file?:Express.Multer.File,){
        return this.userservice.updateOne(req.user.id, user ,file)
    } 


    @Get("/one")
    @Use(AuthMiddleware2)
    findByid(@Req() req:Req){
        return this.userservice.findById(req.user.id)
    }

    @Put("/delete")
     @Use(AuthMiddleware2)
    delete (@Req() req:Req){
        return this.userservice.deleteOne(req.user.id)

    }





 }