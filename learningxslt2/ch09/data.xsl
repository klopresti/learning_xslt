<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>
<xsl:strip-space elements="*"/>

<xsl:template match="/">
 <xsl:apply-templates select="data//*"/>
</xsl:template>

<xsl:template match="data//*">
 <xsl:number level="multiple" count="*" from="data" format="1.1.1 "/>
 <xsl:value-of select="name()"/>
 <xsl:text>: </xsl:text>
 <xsl:text>&#9;</xsl:text>
 <xsl:value-of select="text()"/>
 <xsl:text>&#10;</xsl:text>
</xsl:template>

</xsl:stylesheet>
