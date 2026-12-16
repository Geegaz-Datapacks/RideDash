execute unless items block -30000000 0 1602 container.0 * run return -1
execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{part:{}}}] run return 0

# TODO: handle other types of item (dyes, banners, addons, etc...)