<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="state">
Counties of <xsl:value-of select="@name"/>:
 <xsl:call-template name="nl"/>
 <xsl:apply-templates select="county"/>
</xsl:template>

<xsl:template match="county">
 <xsl:text> - </xsl:text> 
 <xsl:value-of select="."/>
 <xsl:call-template name="nl"/>
</xsl:template>

<xsl:template name="nl">
 <xsl:text>&#10;</xsl:text> 
</xsl:template>

</xsl:stylesheet>
