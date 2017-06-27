<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

 <xsl:template match="member">
   <xsl:text>Number of EU Member States: </xsl:text>
   <xsl:value-of select="count(state)"/>
   <xsl:text>&#10;</xsl:text>
   <xsl:apply-templates select="state/@joined">
    <xsl:sort data-type="number" order="descending"/>
   </xsl:apply-templates>
   <xsl:text>&#10;</xsl:text>
 </xsl:template>

 <xsl:template match="state/@joined">
   <xsl:text> - </xsl:text>
   <xsl:apply-templates select=".."/>
   <xsl:text> (</xsl:text>
   <xsl:value-of select="."/>
   <xsl:text>)&#10;</xsl:text>
 </xsl:template>

</xsl:stylesheet>
