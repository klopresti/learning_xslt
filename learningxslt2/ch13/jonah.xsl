<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

<xsl:template match="volume">
 <xsl:copy>
  <xsl:attribute name="name">Old Testament</xsl:attribute>
  <xsl:apply-templates select="book"/>
 </xsl:copy>
</xsl:template>

<xsl:template match="book">
 <xsl:copy>
  <xsl:attribute name="name">Jonah</xsl:attribute>
  <xsl:copy-of select="document('jonah1.xml')"/>
 </xsl:copy>
</xsl:template>

</xsl:stylesheet>
