// import { Inject, Injectable } from "@tsed/di";
// import { NotFound } from "@tsed/exceptions";
// import { Cart } from "src/entities/Cart.js";
// import { CartItem } from "src/entities/cart_item.js";
// import { Role } from "src/entities/Role.js";
// import { User } from "src/entities/User.js";
// import { Cart_REPOSITORY } from "src/repositories/cartRepo.js";
// import { ITEMS_REPOSITORY } from "src/repositories/ItemsRepo.js";
// import { ROLE_REPOSITORY } from "src/repositories/RoleRepo.js";
// import { USER_REPOSITORY } from "src/repositories/UserRepository.js";
// import { Repository } from "typeorm";

// @Injectable()

// export class cartServices{
//     constructor(@Inject(Cart_REPOSITORY)private cart:Repository<Cart>,
//     @Inject(USER_REPOSITORY) private userRepo :Repository<User>,

// ){}


//     async creat(id:number,data:Partial<Cart>){
//         const user =await this.userRepo.findOne({where:{id}})
//         if(!user){
//             throw new NotFound("")
//         }
        
//         const item=await this.cart.create(
//             {...data,
//                 user}
//         )
//         return this.cart.save(item)
//     }


//     async get (){
//         // return this.cart.find({relations:["user"]})
//         return this.cart.createQueryBuilder("cart")
//     .leftJoinAndSelect("cart.user", "user")       
//     .leftJoinAndMapMany("cart.cartItems",CartItem, "cart_items", "cart_items.cartId = cart.id") 
//     .leftJoinAndSelect("cart_items.product","product")
//     .getMany();

        
//     }

//       async getbyId(id:number){
//         return this.cart.createQueryBuilder("cart")
//     .leftJoinAndSelect("cart.user", "user")       
//     .leftJoinAndMapMany("cart.cartItems",CartItem, "cart_items", "cart_items.cartId = cart.id") 
//     .leftJoinAndSelect("cart_items.product","product").where("cart.userId = :id", { id })
//     .getOne();
//     }


    





// }