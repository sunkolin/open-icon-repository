./fnpack build open-icon-repository

VERSION=$(awk -F'=' '/^version/ {gsub(/[[:space:]]/, "", $2); print $2}' open-icon-repository/manifest)
mv -f open-icon-repository.fpk "open-icon-repository-${VERSION}.fpk"
echo "打包完成: open-icon-repository-${VERSION}.fpk"