<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="africa">
 <xsl:text>The nations of Africa are </xsl:text>
 <xsl:apply-templates select="nation"/>
</xsl:template>

<xsl:template match="nation">
 <xsl:value-of select="name"/>
  <xsl:if test="position() != last()">, </xsl:if>
  <xsl:if test="position() mod 5 = 0">
   <xsl:text>&#10;</xsl:text>
  </xsl:if>
  <xsl:if test="position() = (last() - 1)">and </xsl:if>
  <xsl:if test="position() = last()">.</xsl:if>
</xsl:template>

</xsl:stylesheet>
