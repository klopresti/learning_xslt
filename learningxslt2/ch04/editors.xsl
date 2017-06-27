<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="child::names">
 <xsl:text>The editors of the XML recommendation were:</xsl:text>
 <xsl:text>

 </xsl:text>
 <xsl:apply-templates select="child::name[@title = 'editor']"/>
</xsl:template>

<xsl:template match="child::name[@title = 'editor']">
 <xsl:text>- </xsl:text>
 <xsl:apply-templates select="child::first"/>
 <xsl:text> </xsl:text>
 <xsl:apply-templates select="child::last"/>
 <xsl:text>
 </xsl:text>
</xsl:template>

</xsl:stylesheet>
