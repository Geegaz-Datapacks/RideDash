from beet import Context, Texture, Model, ItemModel, JsonFile
from beet.core.utils import JsonDict

from .airbikes import Ship, ShipPart, COLORS, PARTS

#region Atlas

def split_palette(ctx: Context):
  '''
  Split the palette image using Pillow and remove it from the output pack
  '''
  colors_image = ctx.assets.textures.pop("rida:palettes/ship_colors").image
  for color_index in range(len(COLORS)):
    color = COLORS[color_index]
    color_image = colors_image.crop((0, color_index, 4, color_index+1))
    ctx.assets.textures[f"rida:palettes/ship_{color}"] = Texture(color_image)


def generate_atlas(ctx: Context, atlas: str)->list:
  '''
  Add paletted permutations to the blocks atlas and returns a reference to the textures list<br><br>
  **Note:** palette_colors is a 4*16 image that gets split by this function<br> 
  to create 16 palette images, since it's easier to edit a single image
  '''

  # Create the paletted permutations based on the list of colors
  # and reference all textures that should be paletted
  atlas_paletted = {
    "type": "paletted_permutations",
    "palette_key": "rida:ship_base",
    "permutations": {},
    "textures": []
  }
  # Add a permutation for every color
  for color in COLORS:
    atlas_paletted["permutations"][color] = f"rida:ship_{color}"

  ctx.assets.atlases[atlas].data["sources"].append(atlas_paletted)
  return atlas_paletted["textures"]

#endregion

#region Models

def generate_paletted_model(ctx: Context, model_path: str, target_texture: str):
  '''
  Replace the `target_texture` of the source model at `model_path` by a reference<br>
  and create a child model for every color, using the original value of the `target_texture`
  '''
  parent_model = ctx.assets.models.get(model_path)
  if not parent_model:
    return print(f"Model {model_path} doesn't exist")

  texture_path = parent_model.data["textures"][target_texture]
  parent_model.data["textures"][target_texture] = f"#color"

  for color in COLORS:
    child_model_path = f"{model_path}_{color}"
    child_model_data = {
      "parent": model_path,
      "textures": {
        "color": f"{texture_path}_{color}"
      }
    }
    ctx.assets.models[child_model_path] = Model(child_model_data)

#endregion

#region Items

def get_model_colors(model_path:str)->list:
  '''
  Get a list of the model variation for each dye color
  '''
  # Dye color
  select_cases: list = []
  for color in COLORS:
    select_cases.append({
      "when": f"minecraft:{color}_dye",
      "model": {
        "type": "minecraft:model",
        "model": f"{model_path}_{color}"
      }
    })
  
  return select_cases


def get_banner_colors()->list:
  '''
  Get a list of the models for each banner color
  '''
  # Banner color
  select_cases: list = []
  for color in COLORS:
    select_cases.append({
      "when": f"minecraft:{color}_banner",
      "model": {
        "type": "minecraft:special",
        "base": "rida:ship/banner",
        "model": {
          "type": "minecraft:banner",
          "color": f"{color}"
        }
      }
    })
  
  return select_cases


def generate_paletted_item(ctx: Context, item_name: str, item_model_path: str, part_model_path: str, default_color: str):
  item_select = {
    "type": "select",
    "property": "custom_model_data",
    "cases": get_model_colors(item_model_path),
    "fallback": {
      "type": "model",
      "model": f"{item_model_path}_{default_color}"
    }
  }

  part_select = {
    "type": "select",
    "property": "custom_model_data",
    "cases": get_model_colors(part_model_path),
    "fallback": {
      "type": "model",
      "model": f"{part_model_path}_{default_color}"
    }
  }

  item_model = {
    "model": {
      "type": "select",
      "property": "display_context",
      "cases": [
        {
          "when": "head",
          "model": part_select
        }
      ],
      "fallback": item_select
    }
  }

  ctx.assets.item_models[item_name] = ItemModel(item_model)

#endregion


def beet_default(ctx: Context):
  split_palette(ctx)
  item_textures = generate_atlas(ctx, "minecraft:items")
  block_textures = generate_atlas(ctx, "minecraft:blocks")

  ships_file_path: str | None = ctx.meta.get("ships_file")
  if ships_file_path is None:
    return # Skip if the option doesn't exist

  ships_file = JsonFile(source_path=ships_file_path)
  ships: JsonDict = ships_file.data

  for ship_name in ships:
    ship = Ship.model_validate(ships[ship_name])
    lookup: dict[str, ShipPart] = {
      "nose": ship.nose,
      "body": ship.body,
      "thruster": ship.thruster
    }
    
    for texture in ship.paletted_item_textures:
      item_textures.append(texture)
    
    for texture in ship.paletted_part_textures:
      block_textures.append(texture)

    for part_name in PARTS:
      part: ShipPart = lookup[part_name]

      generate_paletted_model(ctx, part.item_model, part.item_paletted_texture)
      generate_paletted_model(ctx, part.part_model, part.part_paletted_texture)
      generate_paletted_item(ctx, part.item, part.item_model, part.part_model, ship.default_color)
    
    