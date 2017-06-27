<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="thanks">
  <xsl:value-of select="."/>
  <xsl:number value="1000000" grouping-size="3" grouping-separator=","/> 
  <xsl:text>!</xsl:text>
 </xsl:template>

</xsl:stylesheet>
