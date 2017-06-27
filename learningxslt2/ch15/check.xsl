<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
xmlns:saxon="http://icl.com/saxon"
xmlns:msxsl="urn:schemas-microsoft-com:xslt"
xmlns:date="http://exslt.org/dates-and-times"
xmlns:math="http://exslt.org/math"
xmlns:xalan="http://xml.apache.org/xalan">
<xsl:output method="text" encoding="UTF-8"/>
<xsl:param name="avail"/>

<xsl:template match="/">
<xsl:choose>
 <xsl:when test="element-available($avail)">
  Element <xsl:value-of select="$avail"/> is available with this processor. 
 </xsl:when>
 <xsl:when test="function-available($avail)">
  Function <xsl:value-of select="$avail"/> is available with this processor.
 </xsl:when>
 <xsl:otherwise>
  The element or function you requested is not available with this processor.
 </xsl:otherwise>
</xsl:choose>

</xsl:template>

</xsl:stylesheet>
