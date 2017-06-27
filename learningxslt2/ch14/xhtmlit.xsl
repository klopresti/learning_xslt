<?xml version="1.0" encoding="UTF-8" ?>

<html xsl:version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
 xmlns="http://www.w3.org/1999/xhtml">
<body>
<h3>Scandanavian Countries</h3>
 <ul>
  <xsl:for-each select="europe/scandinavia/state">
  <li><xsl:value-of select="."/></li>
  </xsl:for-each>
 </ul>
</body>
</html>
