<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>
<xsl:key name="UN" match="state" use="@cc"/>
<xsl:param name="kp">af</xsl:param>

<xsl:template match="/">
 <xsl:text>The member state </xsl:text>
 <xsl:value-of select="key('UN', $kp)/name"/>
 <xsl:text> was admitted to the UN on </xsl:text>
 <xsl:value-of select="key('UN', $kp)/admitted"/>
 <xsl:text>.</xsl:text>
</xsl:template>

</xsl:stylesheet>
