<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

 <xsl:template match="list">
  <xsl:copy>
   <xsl:apply-templates select="*">
    <xsl:sort select="name()"/>
   </xsl:apply-templates>
  </xsl:copy>
 </xsl:template>

 <xsl:template match="*">
  <xsl:copy>
   <xsl:apply-templates select="item">
    <xsl:sort/>
   </xsl:apply-templates>
  </xsl:copy>
 </xsl:template>

 <xsl:template match="item">
  <xsl:copy-of select="."/>
 </xsl:template>

</xsl:stylesheet>
