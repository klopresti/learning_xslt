<?xml version="1.0" encoding="UTF-8"?>

<scandinavia xsl:version="1.0"
 xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:for-each select="europe/scandinavia/state">
  <country><xsl:value-of select="."/></country>
  </xsl:for-each>
</scandinavia>
