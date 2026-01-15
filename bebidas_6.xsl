<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <meta charset="UTF-8" />
                <title>Bebidas</title>
            </head>
            <body>
                <h2>Bebidas</h2>
                <ul>
                    <xsl:for-each select="menu/bebida">
                        <li>
                            <xsl:choose>
                                
                                <xsl:when test="precio &gt; 2">
                                    <strong><xsl:value-of select="nombre"/></strong>
                                </xsl:when>
                                
                                <xsl:otherwise>
                                    <xsl:value-of select="nombre"/>
                                </xsl:otherwise>
                                
                            </xsl:choose>
                            - <xsl:value-of select="precio"/>€
                        </li>
                    </xsl:for-each>
                </ul>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>