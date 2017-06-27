<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

<xsl:template match="functions">
 <xsl:element name="list">
  <xsl:element name="description">XPath 2.0 Context Functions</xsl:element>
  <xsl:element name="date">
   <xsl:value-of select="current-date()"/>
  </xsl:element>
   <xsl:apply-templates select="function"/>
 </xsl:element>
</xsl:template>

<xsl:template match="function">
 <xsl:copy>
  <xsl:if test="matches(name,'^fn:')">
   <xsl:value-of select="substring(name, 4)"/>
  </xsl:if>
 </xsl:copy>
</xsl:template>

</xsl:stylesheet>
