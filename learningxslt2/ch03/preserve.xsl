<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>
<!--xsl:preserve-space elements="names name"/-->

<xsl:template match="names">
 <xsl:apply-templates/>
</xsl:template>

<xsl:template match="name">
 <xsl:value-of select="position()"/>
 <xsl:text>. </xsl:text>
 <xsl:value-of select="first"/>
 <xsl:text> </xsl:text>
 <xsl:value-of select="last"/>
 <xsl:text>
</xsl:text>
</xsl:template>

</xsl:stylesheet>
