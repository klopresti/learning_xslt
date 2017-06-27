<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:doc="http://www.example.com/documents">
<xsl:output method="xml" indent="yes"/>

<xsl:template match="/">
 <xsl:element name="doc:paragraph"><xsl:apply-templates/></xsl:element>
</xsl:template>

</xsl:stylesheet>
