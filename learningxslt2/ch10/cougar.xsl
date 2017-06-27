<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

<xsl:template match="mammals">
<north.american>
 <mammal>
  <cat><xsl:apply-templates select="mammal[6]"/></cat>
 </mammal>
</north.american>
</xsl:template>

</xsl:stylesheet>
