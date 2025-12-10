import { Inject, Injectable } from "@tsed/di";
import { NotFound } from "@tsed/exceptions";
import { CartItem } from "src/entities/cart_item.js";
import { Order } from "src/entities/Order.js";
import { OrderItems } from "src/entities/Order_Items.js";
import { Product } from "src/entities/Product.js";
import { User } from "src/entities/User.js";
import { ITEMS_REPOSITORY } from "src/repositories/ItemsRepo.js";
import { ORDERITEMS_REPOSITORY } from "src/repositories/OrderItems.js";
import { ORDER_REPOSITORY } from "src/repositories/OrderRepo.js";
import { Product_REPOSITORY } from "src/repositories/ProductRepo.js";
import { USER_REPOSITORY } from "src/repositories/UserRepository.js";
import { Repository } from "typeorm";


@Injectable()
export class OrderServices{
    constructor(@Inject(ORDER_REPOSITORY)private orderRepo :Repository<Order>,
    @Inject(ITEMS_REPOSITORY) private C_Itemsrepo:Repository<CartItem>,
    @Inject(USER_REPOSITORY) private userRepo :Repository<User>,
    @Inject(ORDERITEMS_REPOSITORY) private O_Itemsrepo:Repository<OrderItems>,
    @Inject(Product_REPOSITORY) private productRepo:Repository<Product>,

){}

    async creatOne(id:number){
        const user= await this.userRepo.findOneBy({id})
        if(!user){
            throw new NotFound("the is no user has this id ")
        }

        const cartItems = await this.C_Itemsrepo.find({
            where: { user: { id } },
            relations: ["product"]
        });

        if(cartItems.length==0){
            throw new NotFound("Cart is empty");
        }
        
        
        const order = this.orderRepo.create({
            user
        })

        order.orderItems=await Promise.all(
            cartItems.map(async(i)=>{
             
         return this.O_Itemsrepo.create({
        product:i.product,
        quantity: i.quantity,

      });} ) )
      await this.C_Itemsrepo.delete({ user: { id } });
        return this.orderRepo.save(order)

    }



    async getall(){
        return this.orderRepo.find({relations:["user","orderItems","orderItems.product"]})
    }

    async getOne(id:number){
        const user= await this.userRepo.findOneBy({id});
        if(!user){
            throw new NotFound('');
        }

        const order= await this.orderRepo.find({where:{user:{id}},relations:["orderItems","orderItems.product"]})
        if(!order){
            throw new NotFound('Order not found for this user');
        }
        return order
    }



}