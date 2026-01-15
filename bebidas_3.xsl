<?xml version="1.0" encoding="UTF-8"?>
<!-- Verificar que el procesador XSLT se ejecuta -->

<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html lang="es">
      <head>
        <meta charset="UTF-8" />
        <title>BEBIDAS</title>
      </head>
      <body>
        <table border="1">
            <tr>
                <th>Nombre</th>
                <th>Precio</th>
            </tr>
            <xsl:for-each select="menu/bebida">
            <xsl:if test="tipo = 'fría'">
              <tr>
                <td><xsl:value-of select="nombre" /></td>
                <td><xsl:value-of select="precio" /></td>
              </tr>
            </xsl:if>
            </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>

