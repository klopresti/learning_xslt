<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:include href="wspace.xsl"/>
<xsl:output method="text"/>
<xsl:strip-space elements="*"/>
<xsl:param name="chap" select="1"/>
<xsl:param name="ver" select="1"/>

<xsl:template match="volume/book">
 <xsl:choose>
  <xsl:when test="$chap = 1 and $ver &lt; 18">
   <xsl:call-template name="cite"/>
   <xsl:value-of select="document('jonah1.xml')/chapter/verse[@number=$ver]"/>
  </xsl:when>
  <xsl:when test="$chap = 2 and $ver &lt; 11">
   <xsl:call-template name="cite"/>
   <xsl:value-of select="document('jonah2.xml')/chapter/verse[@number=$ver]"/>
  </xsl:when>
  <xsl:when test="$chap = 3 and $ver &lt; 11">
   <xsl:call-template name="cite"/>
   <xsl:value-of select="document('jonah3.xml')/chapter/verse[@number=$ver]"/>
  </xsl:when>
  <xsl:when test="$chap = 4 and $ver &lt; 12">
   <xsl:call-template name="cite"/>
   <xsl:value-of select="document('jonah4.xml')/chapter/verse[@number=$ver]"/>
  </xsl:when>
  <xsl:otherwise>Not found!</xsl:otherwise>
 </xsl:choose>
</xsl:template>

<xsl:template name="cite">
 <xsl:text>The Book of Jonah</xsl:text>
 <xsl:call-template name="n1"/>
 <xsl:text>Chapter </xsl:text>
 <xsl:value-of select="$chap"/>
 <xsl:text>, verse </xsl:text>
 <xsl:value-of select="$ver"/>
 <xsl:text>: </xsl:text>
 <xsl:call-template name="n2"/>
</xsl:template>

</xsl:stylesheet>
