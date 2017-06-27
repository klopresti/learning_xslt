<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="europe">
   <xsl:apply-templates select="state">
    <xsl:sort order="descending"/>
   </xsl:apply-templates>
   <xsl:text>Number of European States: </xsl:text>
   <xsl:value-of select="count(state)"/>
   <xsl:text>&#10;</xsl:text>
 </xsl:template>

 <xsl:template match="state">
   <xsl:text> - </xsl:text>
   <xsl:apply-templates/>
   <xsl:text>&#10;</xsl:text>
 </xsl:template>

</xsl:stylesheet>
