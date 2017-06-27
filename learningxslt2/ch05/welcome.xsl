<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="greeting">
 <xsl:apply-templates select="welcome[lang('de')]"/>
</xsl:template>

<xsl:template match="welcome[lang('de')]">
 <xsl:text>German: </xsl:text>
 <xsl:value-of select="."/>
 <xsl:text> (ID: </xsl:text>
 <xsl:value-of select="@id"/>
 <xsl:text>)</xsl:text>
</xsl:template>

</xsl:stylesheet>
