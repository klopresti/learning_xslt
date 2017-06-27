<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text" encoding="ISO-8859-1"/>

<xsl:template match="africa | continent.africa">
 <xsl:apply-templates select="nation[10] | continent.africa.country[10]"/>
</xsl:template>

<xsl:template match="nation | continent.africa.country">
 <xsl:choose>
  <xsl:when test="name = 'Chad'">
   <xsl:apply-templates select="name"/>
  </xsl:when>
  <xsl:when test="continent.africa.country.name = 'Chad'">
   <xsl:apply-templates select="continent.africa.country.name"/>
  </xsl:when>
  <xsl:otherwise>
   <xsl:message terminate="yes">Not found!</xsl:message>
  </xsl:otherwise>
 </xsl:choose>
</xsl:template>

<xsl:template match="name | continent.africa.country.name">
 <xsl:value-of select="name()"/>
 <xsl:text>: </xsl:text>
 <xsl:value-of select="."/>
 <xsl:text>&#10;</xsl:text>
</xsl:template>

</xsl:stylesheet>
