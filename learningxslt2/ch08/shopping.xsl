<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="list">
   <xsl:apply-templates select="*">
    <xsl:sort select="name()"/>
   </xsl:apply-templates>
 </xsl:template>

 <xsl:template match="*">
   <xsl:text>Section: </xsl:text>
   <xsl:value-of select="name()"/>
   <xsl:text>&#10;</xsl:text>
   <xsl:apply-templates select="item">
    <xsl:sort/>
   </xsl:apply-templates>
 </xsl:template>

 <xsl:template match="item">
   <xsl:text> * </xsl:text>
    <xsl:apply-templates/>
   <xsl:text>&#10;</xsl:text>
 </xsl:template>

</xsl:stylesheet>
