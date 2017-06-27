<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="mammals">
 <xsl:apply-templates select="mammal"/>
</xsl:template>

<xsl:template match="mammal"/>

<xsl:template match="mammal[6]">
 Found <xsl:value-of select="."/>!
</xsl:template>

</xsl:stylesheet>
