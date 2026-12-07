{
  config,
  lib,
  pkgs,
  username,
  ...
}:
{
  imports = [
    ./pkgs
  ];

  home.username = username;
  home.homeDirectory = lib.mkForce "/Users/${username}";
  home.stateVersion = "24.11";

  programs.home-manager.enable = true;

  # pip同梱のcertifiはemSignルートを含むため、システムの信頼ストアを使わせる
  # pip 26.2.2以上がnixpkgsに入ったら削除
  home.sessionVariables.PIP_CERT = "/etc/ssl/certs/ca-certificates.crt";

  programs.git = {
    enable = true;
    lfs.enable = true; # git-lfs本体とfilter設定を入れる(ゲームの音源・画像管理用)
  };

  home.packages = with pkgs; [
    # 開発ツール
    # python314 # 様子見のため一時無効化
    pyenv
    terraform
    lazydocker
    lazygit
    lazysql
    gcc
    vim
    neovim
    trivy

    # Supabase
    supabase-cli

    # クラウド CLI
    google-cloud-sdk
    awscli2

    # CLI ツール
    tree
    glow
    jq
    yq
    postgresql # psql, pg_dump

    # メディア・ライブラリ系
    ffmpeg

    # OCR 関連
    yazi
    tesseract
    imagemagick
    libarchive

    # DNS 関連
    gnutls
    unbound
  ];
}
