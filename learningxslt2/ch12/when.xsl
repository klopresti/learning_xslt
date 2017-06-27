<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="africa">
 <xsl:apply-templates select="nation"/>
</xsl:template>

<xsl:template match="nation">
 <xsl:choose>
  <xsl:when test="population > 10000000">
   <xsl:text>&#10;</xsl:text>
   <xsl:value-of select="name"/>
   <xsl:text> </xsl:text>
  </xsl:when>
  <xsl:when test="population &lt;= 10000000">
   <xsl:text>[Skip] </xsl:text>
  </xsl:when>
 </xsl:choose>
</xsl:template>

</xsl:stylesheet>
