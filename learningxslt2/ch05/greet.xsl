<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="greet">
 <xsl:apply-templates select="greeting[lang('fr')]"/>
</xsl:template>

<xsl:template match="greeting[lang('fr')]">
 <xsl:text>French: </xsl:text>
 <xsl:value-of select="."/>
</xsl:template>

</xsl:stylesheet>
