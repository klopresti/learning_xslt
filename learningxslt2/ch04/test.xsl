<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="math">
 <xsl:apply-templates select="operand[(. &lt; 50) and (. &gt; 30)]"/>
</xsl:template>

<xsl:template match="operand[(. &lt; 50) and (. &gt; 30)]">
 <xsl:value-of select="."/>
 <xsl:text> + 25 = </xsl:text>
 <xsl:value-of select=". + 25"/>
 <xsl:text>&#10;</xsl:text>
 <xsl:value-of select="."/>
 <xsl:text> * 25 = </xsl:text>
 <xsl:value-of select=". * 25"/>
 <xsl:text>&#10;</xsl:text>
</xsl:template>

</xsl:stylesheet>
