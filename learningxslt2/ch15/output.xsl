<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:saxon="http://icl.com/saxon" extension-element-prefixes="saxon">
<xsl:output method="text" encoding="ISO-8859-1"/>
<xsl:strip-space elements="*"/>

<xsl:template match="python">
 <!-- to result tree as text -->
 <xsl:text>Python 2.3 Keywords&#10;&#10;</xsl:text>
 <xsl:apply-templates select="keyword" mode="text">
  <xsl:sort/>
 </xsl:apply-templates>
 <!-- save as HTML, too -->
 <saxon:output href="keywords.html" method="html" indent="yes"
   saxon:indent-spaces="1">
  <xsl:fallback>
   <xsl:message terminate="yes">ERROR: saxon:output not available!</xsl:message>
  </xsl:fallback>
  <html>
  <body>
  <h3>Python 2.3 Keywords</h3>
  <ol>
   <xsl:apply-templates select="keyword" mode="html">
    <xsl:sort/>
   </xsl:apply-templates>
  </ol>
  </body>
  </html>
 </saxon:output>
</xsl:template>

<xsl:template match="keyword" mode="html">
 <li><xsl:value-of select="."/></li>
</xsl:template>

<xsl:template match="keyword" mode="text">
 <xsl:value-of select="."/>
 <xsl:choose>
 <xsl:when test="not((position() mod 5)=0) and not(position()=last())">
  <xsl:text>&#09;</xsl:text>
 </xsl:when>
 <xsl:otherwise>
  <xsl:text>&#10;</xsl:text>
 </xsl:otherwise>
 </xsl:choose>

</xsl:template>

</xsl:stylesheet>
