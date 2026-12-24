# Termux Tools, Aliases & Functions Cheatsheet
> Auto-generated on 2026-12-24 12:00:00 by `bash-aliases.sh`

## Active Aliases (`~/.bash_aliases`)

| Alias | Command | Notes |
| :--- | :--- | :--- |
| `reload` | `'source ~/.bashrc && bind -f ~/.inputrc 2>/dev/null && echo "✔ Reloaded!"'` | — |
| `ebash` | `'nano ~/.bashrc'` | — |
| `ealias` | `'nano ~/.bash_aliases'` | — |
| `enano` | `'nano ~/.nanorc'` | — |
| `evim` | `'nano ~/.vimrc'` | — |
| `einput` | `'nano ~/.inputrc'` | — |
| `..` | `'cd ..'` | — |
| `...` | `'cd ../..'` | — |
| `....` | `'cd ../../..'` | — |
| `sd` | `'cd /sdcard'` | — |
| `dl` | `'cd /sdcard/Download'` | — |
| `extdir` | `'cd ~/extracted'` | — |
| `convdir` | `'cd ~/converted'` | — |
| `batchdir` | `'cd ~/converted/batch'` | — |
| `tools` | `'cd ~/tools/bash'` | — |
| `addons` | `'cd ~/tools/add-ons'` | — |
| `tree` | `'tree -C'` | — |
| `treed` | `'tree -C -d'` | — |
| `treea` | `'tree -C -a -I ".git|node_modules|__pycache__"'` | — |
| `trees` | `'tree -C -h -s --du'` | — |
| `treep` | `'tree -C -p -u -g -h'` | — |
| `tree2` | `'tree -C -L 2'` | — |
| `tree3` | `'tree -C -L 3'` | — |
| `tree100` | `'tree -C -L 100'` | — |
| `conv` | `'convert_file'` | — |
| `conv-img2vid` | `'conv-all mp4 60'` | — |
| `conv-to-webp` | `'conv-all webp'` | — |
| `conv-to-png` | `'conv-all png'` | — |
| `conv-to-jpg` | `'conv-all jpg'` | — |
| `conv-to-mobi` | `'conv-all mobi'` | — |
| `conv-to-epub` | `'conv-all epub'` | — |
| `conv-to-zip` | `'conv-all zip'` | — |
| `conv-to-mp3` | `'conv-all mp3'` | — |
| `conv-to-flac` | `'conv-all flac'` | — |
| `conv-to-ogg` | `'conv-all ogg'` | — |
| `conv-to-m4a` | `'conv-all m4a'` | — |
| `conv-to-wav` | `'conv-all wav'` | — |
| `conv-to-mp4` | `'conv-all mp4'` | — |
| `conv-to-mkv` | `'conv-all mkv'` | — |
| `conv-to-webm` | `'conv-all webm'` | — |
| `conv-to-gif` | `'conv-all gif'` | — |
| `ff` | `'ff-menu'` | — |
| `ff-files` | `'f=$(find . -maxdepth 4 -type f 2>/dev/null | fzf --height=80% --reverse) && [ -n "$f" ] && check "$f"'` | — |
| `ff-extract` | `'f=$(find . /sdcard/Download -maxdepth 2 -type f \( -iname "*.zip" -o -iname "*.7z" -o -iname "*.rar" -o -iname "*.tar.gz" -o -iname "*.epub" -o -iname "*.cbz" -o -iname "*.apk" \) 2>/dev/null | fzf --height=80% --reverse) && [ -n "$f" ] && extract "$f"'` | — |
| `topcmds` | `'history | awk "{CMD[\$2]++;count++;}END { for (a in CMD)print CMD[a] \" \" CMD[a]/count*100 \"% \" a;}" | grep -v "./" | column -c3 -s " " -t | sort -nr | nl | head -n 25'` | — |
| `api_pypi_requests` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_flask` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_django` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_pandas` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_scipy` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_pillow` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_beautifulsoup4` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_scrapy` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_selenium` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_httpx` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_aiohttp` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_pydantic` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_sqlalchemy` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_boto3` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_rich` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_typer` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_click` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_pytest` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_black` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_ruff` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_mypy` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_yt_dlp` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_opencv_python` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_transformers` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_langchain` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_openai` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_anthropic` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_tiktoken` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_chromadb` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_gradio` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_streamlit` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_jupyter` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_matplotlib` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_seaborn` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_scikit_learn` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_xgboost` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_lightgbm` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_sympy` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_networkx` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_pypdf` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_ebooklib` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_markdown` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_pyyaml` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_toml` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_cryptography` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_paramiko` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_psutil` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_tqdm` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_loguru` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_celery` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_numpy` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_fastapi` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_uvicorn` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_gunicorn` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_pypi_torch` | `"curl -s 'https://pypi.org' | jq '{name: .info.name, version: .info.version, summary: .info.summary}'"` | — |
| `api_npm_express` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_lodash` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_axios` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_moment` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_dayjs` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_uuid` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_dotenv` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_chalk` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_commander` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_yargs` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_zod` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_prisma` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_mongoose` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_socket_io` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_tailwindcss` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_vite` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_webpack` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_esbuild` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_eslint` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_prettier` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_jest` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_vitest` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_playwright` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_puppeteer` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_cheerio` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_marked` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_sharp` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_jimp` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_pdf_lib` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_jszip` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_csv_parser` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_xml2js` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_ws` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_cors` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_helmet` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_jsonwebtoken` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_bcrypt` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_nodemon` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_pm2` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_tsx` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_svelte` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_solid_js` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_astro` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_nuxt` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_remix` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_electron` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_three` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_d3` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_chart_js` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_rxjs` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_react` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_vue` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_next` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_npm_typescript` | `"curl -s 'https://npmjs.org' | jq '{name, version, description}'"` | — |
| `api_docker_ubuntu` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_debian` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_alpine` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_python` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_node` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_nginx` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_redis` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_postgres` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_mysql` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_mariadb` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_mongo` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_busybox` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_golang` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_rust` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_openjdk` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_php` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_ruby` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_perl` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_gcc` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_archlinux` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_fedora` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_rockylinux` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_almalinux` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_caddy` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_traefik` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_haproxy` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_prometheus` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_grafana` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_elasticsearch` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_rabbitmq` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_kafka` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_memcached` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_minio` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_nextcloud` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_wordpress` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_ghost` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_jenkins` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_vault` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_consul` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_docker_etcd` | `"curl -s 'https://docker.com' | jq '[.results[].name]'"` | — |
| `api_gem_rails` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_bundler` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_rake` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_rspec` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_devise` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_sidekiq` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_puma` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_nokogiri` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_sinatra` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_rubocop` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_capybara` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_faker` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_pry` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_jekyll` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_fastlane` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_cocoapods` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_vagrant` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_sass` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_faraday` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_gem_httparty` | `"curl -s 'https://rubygems.org' | jq '{name, version, downloads}'"` | — |
| `api_osv_urllib3` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_jinja2` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_werkzeug` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_cryptography` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_pyyaml` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_pillow` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_requests` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_django` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_flask` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_aiohttp` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_certifi` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_setuptools` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_wheel` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_pip` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_numpy` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_scipy` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_pandas` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_lxml` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_paramiko` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_tornado` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_twisted` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_celery` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_sqlalchemy` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_psycopg2` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_pymongo` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_redis` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_boto3` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_grpcio` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_protobuf` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_onnx` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_tensorflow` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_torch` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_transformers` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_gradio` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_streamlit` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_mlflow` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_ray` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_dask` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_notebook` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_osv_fastapi` | `"curl -s 'https://osv.dev' | jq '{vulns_count: (.vulns | length), latest_vuln: .vulns[0].id}'"` | — |
| `api_dns_google_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_github_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_cloudflare_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_wikipedia_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_termux_dev` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_archlinux_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_ubuntu_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_debian_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_kernel_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_mozilla_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_python_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_rust_lang_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_npmjs_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_pypi_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_docker_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_huggingface_co` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_arxiv_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_openai_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_anthropic_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_reddit_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_stackoverflow_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_ycombinator_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_archive_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_eff_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_torproject_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_signal_org` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_proton_me` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_quad9_net` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_opendns_com` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_dns_1_1_1_1` | `"curl -s 'https://dns.google' | jq '.Answer[] | {name, data, TTL}'"` | — |
| `api_asn_13335` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_15169` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_8075` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_16509` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_32934` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_20940` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_714` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_2914` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_174` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_3356` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_1299` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_6939` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_9009` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_24940` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_16276` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_14061` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_63949` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_20473` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_36352` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_asn_54113` | `"curl -s 'https://bgpview.io' | jq '.data | {asn, name, description_short, country_code}'"` | — |
| `api_coin_bitcoin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_ethereum` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_tether` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_solana` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_ripple` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_usd_coin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_cardano` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_dogecoin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_avalanche_2` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_tron` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_polkadot` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_chainlink` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_toncoin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_shiba_inu` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_litecoin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_bitcoin_cash` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_uniswap` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_stellar` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_monero` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_cosmos` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_ethereum_classic` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_filecoin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_hedera_hashgraph` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_aptos` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_arbitrum` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_optimism` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_near` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_vechain` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_algorand` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_aave` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_maker` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_the_graph` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_render_token` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_injective_protocol` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_fantom` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_theta_token` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_sandbox` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_decentraland` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_axie_infinity` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_zcash` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_dash` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_iota` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_neo` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_kava` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_celo` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_zilliqa` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_waves` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_qtum` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_ravencoin` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_coin_digibyte` | `"curl -s 'https://coingecko.com' | jq ."` | — |
| `api_fx_usd` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_eur` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_gbp` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_uah` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_jpy` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_cad` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_aud` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_chf` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_cny` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_inr` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_brl` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_mxn` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_krw` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_sgd` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_nzd` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_sek` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_nok` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_dkk` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_pln` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_czk` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_huf` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_ron` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_try` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_zar` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_aed` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_sar` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_ils` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_thb` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_idr` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_fx_myr` | `"curl -s 'https://er-api.com' | jq '{base: .base_code, updated: .time_last_update_utc, USD: .rates.USD, EUR: .rates.EUR, GBP: .rates.GBP, UAH: .rates.UAH, JPY: .rates.JPY}'"` | — |
| `api_wx_kyiv` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_lviv` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_odesa` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_kharkiv` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_london` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_paris` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_berlin` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_warsaw` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_prague` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_vienna` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_rome` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_madrid` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_lisbon` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_amsterdam` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_brussels` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_zurich` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_stockholm` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_oslo` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_helsinki` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_copenhagen` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_dublin` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_athens` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_istanbul` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_tokyo` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_seoul` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_singapore` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_sydney` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_melbourne` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_toronto` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_vancouver` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_newyork` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_chicago` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_sanfrancisco` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_losangeles` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_seattle` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_austin` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_miami` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_boston` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_denver` | `"curl -s 'https://wttr.in'"` | — |
| `api_wx_saopaulo` | `"curl -s 'https://wttr.in'"` | — |
| `api_time_europe_kyiv` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_london` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_paris` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_berlin` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_warsaw` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_rome` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_madrid` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_amsterdam` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_stockholm` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_europe_zurich` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_america_new_york` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_america_chicago` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_america_denver` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_america_los_angeles` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_america_toronto` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_america_sao_paulo` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_asia_tokyo` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_asia_seoul` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_asia_singapore` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_asia_dubai` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_asia_kolkata` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_australia_sydney` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_pacific_auckland` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_africa_cairo` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_time_africa_johannesburg` | `"curl -s 'http://worldtimeapi.org' | jq '{timezone, datetime, utc_offset, day_of_week}'"` | — |
| `api_wiki_linux` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_bash_unix_shell` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_termux` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_android_operating_system` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_python_programming_language` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_rust_programming_language` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_c_programming_language` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_artificial_intelligence` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_machine_learning` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_large_language_model` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_neural_network` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_cryptography` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_sha_2` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_public_key_cryptography` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_transport_layer_security` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_domain_name_system` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_tcp_ip` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_internet_protocol` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_http` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_json` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_xml` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_csv` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_epub` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_pdf` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_ffmpeg` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_regular_expression` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_git` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_docker_software` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_kubernetes` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_quantum_computing` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_kyiv` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_ukraine` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_solar_system` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_milky_way` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_black_hole` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_relativity` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_evolution` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_dna` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_photosynthesis` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_wiki_periodic_table` | `"curl -s 'https://wikipedia.org' | jq -r '{title, description, extract}'"` | — |
| `api_book_sherlock` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_dracula` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_frankenstein` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_odyssey` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_iliad` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_shakespeare` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_dickens` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_twain` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_austen` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_tolstoy` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_dostoevsky` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_verne` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_wells` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_lovecraft` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_poe` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_philosophy` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_physics` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_mathematics` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_history` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_mythology` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_python` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_astronomy` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_chemistry` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_biology` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_poetry` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_adventure` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_mystery` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_horror` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_romance` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_book_biography` | `"curl -s 'https://gutendex.com' | jq '.results[0:3] | .[] | {id, title, authors: [.authors[].name]}'"` | — |
| `api_arxiv_transformer` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_diffusion` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_rag` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_quantization` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_reinforcement_learning` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_computer_vision` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_cybersecurity` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_cryptography` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_quantum` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_robotics` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_federated_learning` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_graph_neural` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_compiler` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_distributed_systems` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_zero_knowledge` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_homomorphic` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_bioinformatics` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_genomics` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_astrophysics` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_arxiv_fusion` | `"curl -s 'http://arxiv.org' | grep -E '<title>|<published>' | head -n 10"` | — |
| `api_def_algorithm` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_heuristic` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_ephemeral` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_ubiquitous` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_idempotent` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_asynchronous` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_polymorphism` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_encapsulation` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_abstraction` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_recursion` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_entropy` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_cryptography` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_stochastic` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_deterministic` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_paradox` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_pragmatic` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_resilient` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_modular` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_latency` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_throughput` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_bandwidth` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_protocol` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_daemon` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_kernel` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_compiler` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_interpreter` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_syntax` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_semantics` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_lexicon` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_def_taxonomy` | `"curl -s 'https://dictionaryapi.dev' | jq '.[0] | {word, phonetic, meaning: .meanings[0].definitions[0].definition}'"` | — |
| `api_country_ukraine` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_poland` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_germany` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_france` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_italy` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_spain` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_portugal` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_netherlands` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_belgium` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_switzerland` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_austria` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_sweden` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_norway` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_finland` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_denmark` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_ireland` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_uk` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_canada` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_usa` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_mexico` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_brazil` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_argentina` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_chile` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_japan` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_south_korea` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_taiwan` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_singapore` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_india` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_australia` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_country_new_zealand` | `"curl -s 'https://restcountries.com' | jq '.[0] | {name: .name.common, capital, population, region, languages}'"` | — |
| `api_anime_naruto` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_bleach` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_one_piece` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_attack_on_titan` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_death_note` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_fullmetal_alchemist` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_cowboy_bebop` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_steins_gate` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_cyberpunk` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_chainsaw_man` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_jujutsu_kaisen` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_demon_slayer` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_hunter_x_hunter` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_berserk` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_vinland_saga` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_monster` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_akira` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_ghost_in_the_shell` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_evangelion` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_anime_spirited_away` | `"curl -s 'https://jikan.moe' | jq '.data[] | {title, episodes, score, status}'"` | — |
| `api_meal_pasta` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_pizza` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_burger` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_sushi` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_ramen` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_tacos` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_curry` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_steak` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_salad` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_soup` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_pancakes` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_omelette` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_risotto` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_paella` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_kebab` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_lasagna` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_brownie` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_cheesecake` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_waffles` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `api_meal_dumplings` | `"curl -s 'https://themealdb.com' | jq '.meals[0] | {meal: .strMeal, category: .strCategory, area: .strArea, instructions: .strInstructions[0:300]}'"` | — |
| `ocr` | `'tesseract "$1" stdout -l eng --oem 1 2>/dev/null'` | — |
| `conv-to-txt` | `'conv-all txt'` | — |
| `conv-to-ocrpdf` | `'conv-all pdf'` | — |
| `upd` | `"pkg update && pkg upgrade -y"` | Full system update |
| `cls` | `"clear"` | Clear terminal screen |
| `reload` | `"source ~/.bashrc && echo Reloaded!"` | Reload bashrc & aliases |
| `myip` | `"curl -s ifconfig.me; echo"` | Public IP address |
| `..` | `"cd .."` | Up 1 directory |
| `...` | `"cd ../.."` | Up 2 directories |
| `ll` | `"ls -lah --color=auto"` | Detailed file list |
| `sd` | `"cd /sdcard"` | Android shared storage |
| `dl` | `"cd /sdcard/Download"` | Android Downloads |
| `rm` | `"rm -i"` | Safe remove prompt |
| `cp` | `"cp -i"` | Safe copy prompt |
| `mv` | `"mv -i"` | Safe move prompt |
| `ports` | `"ss -tuln 2>/dev/null || netstat -tuln"` | Listening ports |
| `py` | `"python3"` | Python 3 shortcut |
| `serve` | `"python3 -m http.server 8080"` | Local HTTP server |
| `bat` | `"termux-battery-status | grep -E 'percentage|status'"` | Battery info |
| `clip` | `"termux-clipboard-set"` | Copy stdin to clipboard |
| `paste` | `"termux-clipboard-get"` | Paste clipboard to stdout |
| `open` | `"termux-open"` | Open file/URL in Android |
| `disk` | `"du -ah . | sort -rh | head -n 10"` | Top 10 largest items |
| `clean` | `"pkg autoclean && pkg clean"` | Clean package cache |
| `gs` | `"git status -s"` | Git short status |
| `ga` | `"git add ."` | Git stage all |
| `gc` | `"git commit -m"` | Git commit |
| `gp` | `"git push"` | Git push |
| `lw` | `"ls -lah --color=auto"` | Detailed file list shortcut |

## Custom Bash Functions (`~/.bash_aliases`)

| Function | Purpose |
| :--- | :--- |
| `ai` | Custom Bash function in `~/.bash_aliases` |
| `ai_code` | Custom Bash function in `~/.bash_aliases` |
| `ai_json` | Custom Bash function in `~/.bash_aliases` |
| `ai_tldr` | Custom Bash function in `~/.bash_aliases` |
| `ai_explain` | Custom Bash function in `~/.bash_aliases` |
| `ai_fixbash` | Custom Bash function in `~/.bash_aliases` |
| `ai_regex` | Custom Bash function in `~/.bash_aliases` |
| `ai_commit` | Custom Bash function in `~/.bash_aliases` |
| `ai_cron` | Custom Bash function in `~/.bash_aliases` |
| `ai_oneliner` | Custom Bash function in `~/.bash_aliases` |
| `ai_img` | Custom Bash function in `~/.bash_aliases` |
| `ai_read` | Custom Bash function in `~/.bash_aliases` |
| `ai_search` | Custom Bash function in `~/.bash_aliases` |
| `ai_wiki` | Custom Bash function in `~/.bash_aliases` |
| `ai_ddg` | Custom Bash function in `~/.bash_aliases` |
| `ocr` | Custom Bash function in `~/.bash_aliases` |
| `mkcd` | Custom Bash function in `~/.bash_aliases` |
| `extract` | Custom Bash function in `~/.bash_aliases` |
| `conv` | Custom Bash function in `~/.bash_aliases` |
