<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

<xsl:template match="list">
<xsl:copy>
 <xsl:for-each-group select="function" group-by="@type">
  <functions type="{@type}">
   <xsl:value-of select="current-group()" separator=", "/>
  </functions>
 </xsl:for-each-group>
</xsl:copy>
</xsl:template>

</xsl:stylesheet>
