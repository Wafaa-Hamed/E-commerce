import { Controller } from "@tsed/di";
import { Get, Post, Delete, Put} from "@tsed/schema";
import { BodyParams, PathParams } from "@tsed/platform-params";
import { Inject } from "@tsed/di";
import { OrderServices } from "src/services/OrderServices.js";
import { ItemsServices } from "src/services/ItemsServices.js";
import bodyParser from "body-parser";
import { CartItem } from "src/entities/cart_item.js";
import { Req, Res } from "@tsed/platform-http";
import { Use } from "@tsed/platform-middlewares";
import { AuthMiddleware2 } from "src/middlewares/middleware2.js";

@Controller("/items")
export class ItemsController {
  constructor(@Inject(ItemsServices) private items: ItemsServices) {}

  @Get("/")
  all() {
    return this.items.get();
  }

  @Post("/creat")
  @Use(AuthMiddleware2) 
  create(@Req() req:Req,@BodyParams()data:{productId:number}) {
    return this.items.creat(req.user.id,data);
  }


  
@Delete("/delete/:itemId")
deleteItem(@PathParams("itemId") itemId: number) {
  return this.items.remove(itemId); 
}

@Get("/one")
@Use(AuthMiddleware2) 

getOne(@Req() req :Req ){
  return this.items.getOneByID(req.user.id)
}

@Put("/update/:id")
update(@PathParams("id") itemId: number,@BodyParams()data:Partial<CartItem>){
  return this.items.update(itemId,data);
}
  
}
