<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="province">
 <xsl:text>Yukon Territory Cities</xsl:text>
 <xsl:call-template name="nl">
  <xsl:with-param name="nl" select="'&#10;&#10;'"/>
 </xsl:call-template>
 <xsl:apply-templates select="city"/>
</xsl:template>

<xsl:template match="city">
 <xsl:text> -> </xsl:text>
 <xsl:value-of select="."/>
 <xsl:call-template name="nl">
  <xsl:with-param name="nl" select="'&#10;'"/>
 </xsl:call-template>
</xsl:template>

<xsl:template match="city[.='Dawson']">
 <xsl:text> -> </xsl:text>
 <xsl:value-of select="."/> 
 <xsl:call-template name="nl">
  <xsl:with-param name="nl" select="' (second largest city in the Yukon)&#10;'"/>
 </xsl:call-template>
</xsl:template>

<xsl:template match="city[.='Whitehorse']">
 <xsl:text> -> </xsl:text>
 <xsl:value-of select="."/> 
 <xsl:call-template name="nl">
  <xsl:with-param name="nl" select="' (largest city in the Yukon)&#10;'"/>
 </xsl:call-template>
</xsl:template>

<xsl:template name="nl">
 <xsl:param name="nl"/>
 <xsl:value-of select="$nl"/>
</xsl:template>

</xsl:stylesheet>
