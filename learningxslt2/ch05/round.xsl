<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="math">
 <xsl:apply-templates select="up|down"/>
</xsl:template>

<xsl:template match="up|down">
 <xsl:value-of select="round(sum(operand))"/>
 <xsl:text> </xsl:text>
</xsl:template>

</xsl:stylesheet>
