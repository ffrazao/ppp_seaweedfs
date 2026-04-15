FROM chrislusf/seaweedfs:latest

# Expõe as portas essenciais:
# 8333: API compatível com Amazon S3
# 9333: Painel Administrativo Web (Master)
# 8888: Filer (Sistema de arquivos distribuído)
EXPOSE 8333 9333 8888

# Inicia o servidor em modo "standalone" ativando o S3
ENTRYPOINT ["weed", "server", "-dir=/data", "-s3"]
