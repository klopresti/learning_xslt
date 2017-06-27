<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

<xsl:template match="message">
 <xsl:element name="{concat('my', name())}"><xsl:apply-templates/></xsl:element>
</xsl:template>

</xsl:stylesheet>
