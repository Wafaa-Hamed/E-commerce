import { Controller } from "@tsed/di";
import { Get, Post } from "@tsed/schema";
import { BodyParams, PathParams } from "@tsed/platform-params";
import { Inject } from "@tsed/di";
import { OrderServices } from "src/services/OrderServices.js";
import { RoleServices } from "src/services/RoleServices.js";
import { Role } from "src/entities/Role.js";

@Controller("/role")
export class roleController {
  constructor(@Inject(RoleServices) private role: RoleServices) {}
  @Post("/creat")
  create(@BodyParams()data:Partial<Role>) {
    return this.role.creat(data);
  }

  @Get("/")
  get(){
    return this.role.all()
  }
}
