<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="outline">
 <xsl:apply-templates select="section"/>
 <xsl:text>&#10;</xsl:text>
 <xsl:text>see http://www.usmint.gov and http://www.bep.treas.gov</xsl:text>
 <xsl:text>&#10;</xsl:text>
</xsl:template>

<xsl:template match="section">
 <xsl:number format="I. "/>
 <xsl:value-of select="@title"/>
 <xsl:text>&#10;</xsl:text>
 <xsl:apply-templates select="item"/>
</xsl:template>

<xsl:template match="item">
 <xsl:number format=" a. "/>
 <xsl:value-of select="text()"/>
 <xsl:text>&#10;</xsl:text>
</xsl:template>

</xsl:stylesheet>
