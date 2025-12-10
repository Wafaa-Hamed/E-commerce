import { Inject, Injectable } from "@tsed/di";
import{USER_REPOSITORY} from "../repositories/UserRepository.js";
import { User } from "src/entities/User.js";
import{Repository}from "typeorm"
import { ORDER_REPOSITORY } from "src/repositories/OrderRepo.js";
import { Order } from "src/entities/Order.js";
import { Role } from "src/entities/Role.js";
import { ROLE_REPOSITORY } from "src/repositories/RoleRepo.js";
import { BadRequest, NotFound, Unauthorized } from "@tsed/exceptions";
import { JwtSevice } from "./jwtService.js";
import nodemailer, { Transporter } from 'nodemailer';
import { error } from "console";
import { Partial } from "@tsed/schema";


@Injectable()
export class UserServices{

    constructor(@Inject(USER_REPOSITORY) private userRepo :Repository<User>,
    @Inject(ORDER_REPOSITORY)private orderRepo :Repository<Order>,
    @Inject(ROLE_REPOSITORY) private Rolerepo:Repository<Role>,
    @Inject(JwtSevice) private jwtservice :JwtSevice

){}


    async signUp(data:Partial<User>){
        console.log("data is",data)
        const user= await this.userRepo.findOneBy({email:data.email})
        // console.log('user',user)
        // console.log("found user:", user);
        if(user){
            throw new BadRequest("email already exist")
        }
        const code =Math.floor(1000+Math.random()*9000).toString()
        const transporter:Transporter= nodemailer.createTransport({
        host:"smtp.gmail.com",
        port:465,
        secure:true,
        auth:{
            user:process.env.USER_GMAIL,
            pass:process.env.USER_PASS
        }
            
        })

        const message = {
        from: process.env.USER_GMAIL,
        to: data.email,
        subject: 'Verification Code',
        text: `Your verification code is: ${code}`
      };
      const token=this.jwtservice.generateToken({key:code,data:data});
      await transporter.sendMail(message)   
      
      return { token };

    }

    async verfiy(data:Partial<User>,code:string){

        let role = data.role;
        if(!role){
        const rolee = await this.Rolerepo.findOneBy({name:"user"});
        if(!rolee){
        throw new NotFound("Default role not found");
        }
        role=rolee}

         const user =this.userRepo.create(
            {...data,
                role
            }
        )
        
        user.isVerified=true
        
        await this.userRepo.save(user)
        const token =this.jwtservice.generateToken({
            id:user.id,
            role:user.role.name
        })
       return {user,token}

    }

    async login(email:string,password:string){
        const user= await this.userRepo.findOne({where:{email},relations: ["role"]})
        if(!user || user.password!=password){
            throw new Unauthorized("")
        }

        const token =this.jwtservice.generateToken({
            id:user.id,
            role:user.role.name
        })

        return{token}




    }

    async findAll (){
        return  this.userRepo.createQueryBuilder("user").
            leftJoinAndSelect("user.role","role").
            leftJoinAndMapMany( 
            "user.orders",         
             Order,                 
            "order",               
            "order.userId = user.id").
            leftJoinAndSelect("order.orderItems","orderItems").
            leftJoinAndSelect("orderItems.product","product")
           
            .getMany()
 }

    async creatOne(data:Partial<User>){
        let role = data.role;
        if(!role){
        const rolee = await this.Rolerepo.findOneBy({name:"user"});
        if(!rolee){
        throw new NotFound("Default role not found");
        }
        role=rolee}
        const user=  this.userRepo.create({...data,
            role
            
        }

        );
        return this.userRepo.save(user) }



    async updateOne(id:number,data:Partial<User>,file?:Express.Multer.File){

        const user= await this.userRepo.findOneBy({id})
        if(!user){
            throw new NotFound("");
        }
        const updatedData:Partial<User>={...data}
        if(file){
            updatedData.url=`public/profilePage/${file.filename}`
        }
         await this.userRepo.update(id,updatedData)

         return await this.userRepo.findOneBy({id});
    }

    async deleteOne (id:number){
        return this.userRepo.delete(id)
    }

    async findById (id:number){
        const user = await this.userRepo.createQueryBuilder("user").leftJoinAndMapMany( "user.orders",         
             Order,                 
            "order",               
            "order.userId = user.id").
             leftJoinAndSelect("order.orderItems","orderItems").
             leftJoinAndSelect("orderItems.product","product").
             where("user.id =:id",{id}).getOne()

             if (! user) {
              throw new NotFound("User not found");
           }
             return user;}

}