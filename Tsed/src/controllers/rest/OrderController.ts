import { Controller } from "@tsed/di";
import { Get, Post } from "@tsed/schema";
import { BodyParams, PathParams } from "@tsed/platform-params";
import { Inject } from "@tsed/di";
import { OrderServices } from "src/services/OrderServices.js";
import { Req } from "@tsed/platform-http";
import { Use } from "@tsed/platform-middlewares";
import { AuthMiddleware2 } from "src/middlewares/middleware2.js";

@Controller("/order")
export class OrderController {
  constructor(@Inject(OrderServices) private order: OrderServices) {}

  // GET /rest/order
  @Get("/")
  getAll() {
    return this.order.getall();
  }

  // POST /rest/order/creat/:id
  @Post("/creat")
  @Use(AuthMiddleware2)
  create(@Req() req:Req) {
    let id=req.user.id
    return this.order.creatOne(id);
  }

  @Get("/one")
  @Use(AuthMiddleware2)
  getOne(@Req() req :Req){
    return this.order.getOne(req.user.id)
    
  }
}
