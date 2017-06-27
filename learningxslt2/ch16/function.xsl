<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:xs="http://www.w3.org/2001/XMLSchema-datatypes"
xmlns:wy="http://www.wyeast.net/functions">
<xsl:output method="text"/>
<xsl:function name="wy:kilometers">
 <xsl:param name="miles" as="xs:decimal"/>
 <xsl:sequence select="$miles * 1.609347"/> 
</xsl:function>

<xsl:template match="/">
 <xsl:apply-templates select="trip"/>
</xsl:template>

<xsl:template match="trip">
 <xsl:apply-templates select="distance"/>
</xsl:template>

<xsl:template match="distance">
 <xsl:text>The distance from </xsl:text> 
 <xsl:value-of select="location"/>
 <xsl:text> to </xsl:text> 
 <xsl:value-of select="destination"/>
 <xsl:text> is </xsl:text> 
 <xsl:value-of select="round(wy:kilometers(miles))"/>
 <xsl:text> kilometers.&#10;</xsl:text> 
</xsl:template>

</xsl:stylesheet>
