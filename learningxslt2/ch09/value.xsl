<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="provinces">
   <xsl:apply-templates select="name">
    <xsl:sort order="descending"/>
   </xsl:apply-templates>
 </xsl:template>

 <xsl:template match="name">
   <xsl:number value="position()" format="1. "/>
   <xsl:apply-templates/>
   <xsl:text>&#10;</xsl:text>
 </xsl:template>

</xsl:stylesheet>
