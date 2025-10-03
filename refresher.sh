cd ..
rm -rf xoacademytypes
rm -rf api.json
wget --secure-protocol=TLSv1_2 https://xoacademy.bimonet.com/docs/api.json
openapi-generator-cli generate \
      -i api.json \
      -g dart-dio \
      -o xoacademytypes
cd xoacademytypes
dart run build_runner build --delete-conflicting-outputs
cd xoacademyflutter
flutter pub get