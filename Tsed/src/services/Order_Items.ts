// import { Inject, Injectable } from "@tsed/di";
// import { privateDecrypt } from "crypto";
// import { ORDERITEMS_REPOSITORY } from "src/repositories/OrderItems.js";
// import { OrderItems } from "src/entities/Order_Items.js";
// import { Repository } from "typeorm";
// import { USER_REPOSITORY } from "src/repositories/UserRepository.js";
// import { Product_REPOSITORY } from "src/repositories/ProductRepo.js";
// import { User } from "src/entities/User.js";
// import { Product } from "src/entities/Product.js";
// import { ORDER_REPOSITORY } from "src/repositories/OrderRepo.js";
// import { Order } from "src/entities/Order.js";
// import { NotFound } from "@tsed/exceptions";

// export class ItemsServices{
//     constructor(@Inject(ORDERITEMS_REPOSITORY) private O_Itemsrepo:Repository<OrderItems>,
//                 @Inject(ORDER_REPOSITORY) private orderrepo:Repository<Order>,
//                 @Inject(USER_REPOSITORY) private userRepo :Repository<User>,
//                 @Inject(Product_REPOSITORY) private productRepo:Repository<Product>
//                 ){}

//     async create(id :number, data:{productId:number,quantity:number}){
//         const order=await this.orderrepo.findOneBy({id});
//         if(!order){
//             throw new NotFound("");
//         }
//         const product= await this.productRepo.findOneBy({id:data.productId})
//         if(!product){
//             throw new NotFound("")

//         }

//         const item=await this.O_Itemsrepo.create({
//             ...data,
//             order,
//             product
//         })
//         return this.O_Itemsrepo.save(item);
//     }    


// }