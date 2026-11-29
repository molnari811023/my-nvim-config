# Root-specifikus Neovim és Bash beállítások

A fő `nvim/` konfiguráció már eleve kompatibilis a `root` felhasználóval (`vim.fn.expand("~")` és `vim.uv.getuid() ~= 0` kezeléssel), így külön Neovim konfig másolatra nincs szükség.

## Telepítés `root` alá

```bash
sudo mkdir -p /root/.config
sudo cp -r nvim /root/.config/nvim
sudo cp root/.bashrc /root/.bashrc
sudo chown -R root:root /root/.config/nvim /root/.bashrc
```
