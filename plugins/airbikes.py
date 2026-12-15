from beet import Context, Model, ItemModel
from typing import Literal, Optional
from pydantic import BaseModel, Field

COLORS: list = [
  "white",
  "light_gray",
  "gray",
  "black",
  "brown",
  "red",
  "orange",
  "yellow",
  "lime",
  "green",
  "cyan",
  "light_blue",
  "blue",
  "purple",
  "magenta",
  "pink"
]
PARTS: list = [
  "nose",
  "body",
  "thruster"
]

class ShipPart(BaseModel):
  item: str
  item_model: str
  item_paletted_texture: str = "layer0"
  part_model: str
  part_paletted_texture: str = "1"
  stats: list[int] = Field(min_length=3, max_length=3)


class Ship(BaseModel):
  default_color: Literal[*COLORS] # pyright: ignore[reportInvalidTypeForm]
  paletted_item_textures: list[str]
  paletted_part_textures: list[str]
  nose: ShipPart
  body: ShipPart
  thruster: ShipPart