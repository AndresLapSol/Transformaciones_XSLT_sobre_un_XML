<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8" />
                <title>Bebidas Ordenadas</title>
            </head>
            <body>
                <h2>Lista de precios</h2>
                <ul>
                    <xsl:for-each select="menu/bebida">
                        
                        <xsl:sort select="precio" data-type="number" order="descending"/>

                        <li>
                            <xsl:value-of select="nombre"/> - 
                            <strong><xsl:value-of select="precio"/>€</strong>
                        </li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>