pip install -q uv==0.13.4
sudo apt-get update > /dev/null 2>&1; sudo make install_antlr_cli 2>&1 | tail -1
[ "$SHARD" = 1 ] && git checkout -q HEAD~1 && echo "ON BASE" || echo "ON FIX"
make generate > /tmp/g.log 2>&1 || { tail -15 /tmp/g.log; exit 1; }
make -C ingestion check_import_layers > /tmp/l.log 2>&1 && echo "LAYERS PASS" || echo "LAYERS FAIL"
tail -60 /tmp/l.log
