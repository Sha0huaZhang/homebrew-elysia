# homebrew-elysia

[Elysia](https://github.com/Sha0huaZhang/Elysia) 的 Homebrew tap。

```sh
brew tap sha0huazhang/elysia
brew install --cask elysia
```

升级：

```sh
brew upgrade --cask elysia
```

Elysia 的「设置 → 版本」会识别通过本 tap 安装的副本，并直接提示 `brew upgrade --cask elysia`。
安装后若被 Gatekeeper 拦下（未公证），右键 →「打开」，或：

```sh
xattr -dr com.apple.quarantine "/Applications/Elysia.app"
```
