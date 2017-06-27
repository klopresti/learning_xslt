<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="us">
   <xsl:apply-templates select="state"/>
 </xsl:template>

 <xsl:template match="state">
  <xsl:number format="&#x0020;a.&#x0009;"/> 
  <xsl:value-of select="."/>
  <xsl:text>&#10;</xsl:text>
 </xsl:template>

</xsl:stylesheet>
