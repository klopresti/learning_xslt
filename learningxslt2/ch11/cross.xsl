<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>
<xsl:key name="Capital" match="capital" use="@usstate"/>
<xsl:key name="State" match="usstate" use="text()"/>
<xsl:param name="cr">Arizona</xsl:param>

<xsl:template match="/">
 <xsl:apply-templates select="document('capitals.xml')/capitals"/>
 <xsl:text>, </xsl:text>
 <xsl:value-of select="key('State', $cr)"/>
</xsl:template>

<xsl:template match="capitals">
 <xsl:value-of select="key('Capital', $cr)"/>
</xsl:template>

</xsl:stylesheet>
