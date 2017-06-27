<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="xml" indent="yes"/>

 <xsl:attribute-set name="new">
  <xsl:attribute name="founding">no</xsl:attribute>
 </xsl:attribute-set>

 <xsl:template match="eu">
  <xsl:apply-templates select="member"/>
 </xsl:template>

 <xsl:template match="member">
 <eu>
  <members>
   <xsl:apply-templates select="state[not(@founding)]"/>
  </members>
 </eu>
 </xsl:template>

 <xsl:template match="state">
  <xsl:copy use-attribute-sets="new">
   <xsl:apply-templates/>
  </xsl:copy>
 </xsl:template>

</xsl:stylesheet>
