<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="provinces">
   <xsl:apply-templates select="name"/>
 </xsl:template>

 <xsl:template match="name">
  <xsl:value-of select="position()"/>
  <xsl:text>. </xsl:text>
  <xsl:value-of select="."/>
  <xsl:text>&#10;</xsl:text>
 </xsl:template>

</xsl:stylesheet>
