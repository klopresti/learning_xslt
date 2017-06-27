<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

 <xsl:template match="eu">
  <xsl:copy>
   <xsl:apply-templates select="candidate"/>
  </xsl:copy>
 </xsl:template>

 <xsl:template match="candidate">
  <xsl:copy>
   <xsl:copy-of select="state"/>
  </xsl:copy>
 </xsl:template>

</xsl:stylesheet>
