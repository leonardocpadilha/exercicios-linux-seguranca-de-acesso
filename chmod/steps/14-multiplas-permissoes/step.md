## CONTINUANDO...

Você avançou na rotina do suporte técnico da UTFPR e agora precisa aplicar políticas de acesso mais refinadas no servidor de arquivos. A coordenação solicitou ajustes específicos de segurança, exigindo o uso de notação simbólica para regras combinadas e notação octal recursiva para proteger a privacidade de diretórios inteiros.

# SITUAÇÃO-PROBLEMA 14

No diretório `/dados/scripts/`, o arquivo de automação `publicar_notas.sh` precisa passar por uma atualização de acessos para a equipe de docentes e estagiários. O arquivo atualmente possui permissões restritas.

O coordenador solicitou as seguintes alterações simultâneas utilizando a **notação simbólica**:
- Conceder permissão de execução ao proprietário do arquivo.
- Conceder permissão de leitura e escrita aos membros do grupo.
- Remover qualquer permissão de escrita dos outros usuários, garantindo que eles apenas leiam o arquivo se necessário.

*Para você pensar:*
*Como é possível aplicar alterações para diferentes públicos (proprietário, grupo e outros) em um único comando chmod sem precisar executá-lo três vezes separadamente?*

## Parte Prática:

1. Inspecione no terminal as permissões atuais do arquivo `publicar_notas.sh`.
2. Execute em uma única linha de comando utilizando notação simbólica as alterações para as três regras de acesso solicitadas.
3. Confirme com a listagem detalhada se as permissões do proprietário, do grupo e dos outros usuários ficaram exatamente como foi solicitado.
