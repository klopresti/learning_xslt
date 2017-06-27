<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="/">
 <xsl:apply-templates select="child::names"/>
</xsl:template>

<xsl:template match="child::names">
 <xsl:apply-templates select="child::name[4]/attribute::title"/>
</xsl:template>

<xsl:template match="child::name[4]/attribute::title">
 <xsl:text>The XML 1.0 WG's </xsl:text>
 <xsl:value-of select="self::node()"/>
 <xsl:text> was </xsl:text>
 <xsl:value-of select="parent::name/child::given"/>
 <xsl:text> </xsl:text>
 <xsl:value-of select="parent::name/child::family"/>
 <xsl:text>.</xsl:text>
</xsl:template>

</xsl:stylesheet>
