<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>
<xsl:key name="UN" match="state" use="@cc"/>

<xsl:template match="/">
 <xsl:value-of select="key('UN', 'au')/name"/>
</xsl:template>

</xsl:stylesheet>
