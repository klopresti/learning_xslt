<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="generator">
   <xsl:apply-templates select="num"/>
 </xsl:template>

 <xsl:template match="num">
   <xsl:number format="&#10;" grouping-size="3" grouping-separator=","/> 
 </xsl:template>

</xsl:stylesheet>
