# Recursos de La Komu (web estática en Dokploy)

Guías y lead magnets de La Komu, servidos desde nuestro propio servidor (VPS de Hostinger con Dokploy). Reemplaza a Netlify desde el 29-nov-2026, por orden de Rodrigo.

| ruta | qué es | origen |
|---|---|---|
| `/invierteen4pasos/` | guía «invierte en 4 pasos», con la estructura del reel del 28-nov y el contenido de la «Guía de cero a inversionista» de Skool | nueva, 29-nov-2026 |
| `/boveda-tarjetas-de-credito/` | bóveda de tarjetas de crédito del Perú, link oculto para miembros (noindex) | rediseño con el sistema de lakomu.org, 17-dic-2026 |
| `/boveda-fuentes-de-ingresos/` | bóveda de 7 negocios para una segunda fuente de ingresos, link oculto (noindex) | rediseño con el sistema de lakomu.org, 17-dic-2026 |
| `/informe-ia/` | «Cómo invertir en la nueva era de la IA» (colaboración con XTB) | copia de `02_Adquisicion/01_Lead_Magnets/Informe_IA_XTB.html` (hoy también en como-invertir-en-la-ia.netlify.app) |

## Cómo se publica (según Rayyan)
- El código vive en GitHub; nada de zips.
- Dokploy construye el `Dockerfile` (nginx) y sirve el contenido en el dominio que se le asigne.
- En el VPS solo se suben webs, porque los recursos son limitados.
- Credenciales: bloques `dokploy` y `vps_hostinger` en `~/.config/komu/credentials.json`.

## En Dokploy (desde el 29-nov-2026)
- Proyecto «La Komu» (`9C5_NZVRr4lzdkNrKTXNt`) → aplicación `lakomu-recursos` (`aIeONyADg8sbsZ1LmqLiq`), que construye desde el repo público `github.com/rodrigo-al-millon/lakomu-recursos`, rama `main`, con el Dockerfile.
- Dirección temporal: http://lakomu-recursos-erwr4c-5ee9cf-82-112-245-1.sslip.io/invierteen4pasos/ (sin https).
- Para actualizar: push a `main` y Deploy en Dokploy. No hay despliegue automático (el repo no usa la app de GitHub).

## Probar en local
```bash
docker build -t lakomu-recursos . && docker run --rm -p 8080:80 lakomu-recursos
```
Luego abrir http://localhost:8080/invierteen4pasos/

## Pendiente
- Dominio: hoy `lakomu.org` apunta a Lovable, así que la ruta `/invierteen4pasos` no puede salir de Dokploy sin mover todo el dominio. Opciones: un subdominio apuntando al VPS, o migrar `lakomu.org` completo (decide Rodrigo con Rayyan).
