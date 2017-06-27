<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="math">
 <xsl:value-of select="sum(operand)"/>
</xsl:template>

</xsl:stylesheet>
