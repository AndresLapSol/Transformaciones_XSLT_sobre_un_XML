<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8" />
                <title>Bebidas Templates</title>
            </head>
            <body>
                <h2>Lista de Bebidas</h2>
                <ul>
                    <xsl:apply-templates select="menu/bebida"/>
                </ul>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="bebida">
        <li>
            <xsl:value-of select="nombre"/> - 
            <strong><xsl:value-of select="precio"/>€</strong>
        </li>
    </xsl:template>

</xsl:stylesheet>