<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="africa">
 <xsl:apply-templates select="nation"/>
</xsl:template>

<xsl:template match="nation">
 <xsl:choose>
  <xsl:when test="population = 10000000">
   <xsl:value-of select="name"/>
   <xsl:text> = 10M</xsl:text>
   <xsl:text>&#10;</xsl:text>
  </xsl:when>
  <xsl:when test="population = 1000000">
   <xsl:value-of select="name"/>
   <xsl:text> = 1M</xsl:text>
   <xsl:text>&#10;</xsl:text>
  </xsl:when>
  <xsl:otherwise>
   <xsl:message terminate="yes">Not found!</xsl:message>
  </xsl:otherwise>
 </xsl:choose>
</xsl:template>

</xsl:stylesheet>
