<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
xmlns:xalan="http://xml.apache.org/xalan" extension-element-prefixes="xalan">
<xsl:output method="xml" indent="yes"/>
<xsl:variable name="frag">
<python>
 <description>Python 2.3 String Escapes</description>
 <escape purpose="ignore EOL">\</escape>
 <escape purpose="backslash">\\</escape>
 <escape purpose="octal value">\ddd</escape>
 <escape purpose="hexadecimal">\xXX</escape>
 <escape purpose="other">\other</escape>
 <escape purpose="single quote">\'</escape>
 <escape purpose="double quote">\"</escape>
</python>
</xsl:variable>     

<xsl:template match="python">
 <xsl:copy>
  <xsl:copy-of select="xalan:nodeset($frag)/python/*"/>
  <xsl:apply-templates select="escape"/>
 </xsl:copy>
</xsl:template> 

<xsl:template match="escape">
 <xsl:copy-of select="."/>
</xsl:template> 

</xsl:stylesheet>
