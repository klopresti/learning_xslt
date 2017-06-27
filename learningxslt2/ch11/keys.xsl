<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>
<xsl:key name="State" match="state" use="name"/>
<xsl:key name="UN" match="state" use="@cc"/>

<xsl:template match="/">
 <xsl:value-of select="key('State', 'Germany')/name"/>
 <xsl:text> </xsl:text>
 <xsl:value-of select="key('UN', 'de')/admitted"/>
</xsl:template>

</xsl:stylesheet>
