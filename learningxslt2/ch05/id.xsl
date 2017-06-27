<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="provinces">
 <xsl:apply-templates select="id('NU')"/>
</xsl:template>

<xsl:template match="id('NU')">
 <xsl:value-of select="name"/>
</xsl:template>

</xsl:stylesheet>
