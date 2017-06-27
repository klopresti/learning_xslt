<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="poem">
 <xsl:value-of select="concat(line[1], '&#10;',
                              line[2], '&#10;',
                              '&#32;&#32;&#32;',
                              line[3], '&#10;',
                              '&#32;&#32;&#32;',
                              line[4], '&#10;',
                              line[5], '&#10;',
                              '&#9;&#9;-',
                              attribution)"/>
</xsl:template>

</xsl:stylesheet>
