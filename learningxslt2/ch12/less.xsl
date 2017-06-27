<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="africa">
 <xsl:apply-templates select="nation"/>
</xsl:template>

<xsl:template match="nation">
 <xsl:text> * </xsl:text>
 <xsl:value-of select="name"/>
  <xsl:if test="population &lt;= 10000000">
   <xsl:text> (&lt;= to 10M)</xsl:text>
  </xsl:if>
 <xsl:text>&#10;</xsl:text>
</xsl:template>

</xsl:stylesheet>
