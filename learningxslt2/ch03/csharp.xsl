<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="text"/>

<xsl:template match="name">
using System;
using System.Xml;

class Name {

    static void Main() {
        XmlTextWriter w = new XmlTextWriter(Console.Out);
         w.Formatting = Formatting.Indented;
         w.Indentation = 1;
         w.WriteStartDocument();
         w.WriteStartElement("<xsl:value-of select="name()"/>");
         w.WriteAttributeString("title", "Mr.");
          w.WriteElementString("family", "<xsl:value-of select="last"/>");
          w.WriteElementString("given", "<xsl:value-of select="first"/>");
         w.WriteEndElement();
        w.Close();

    }

}
</xsl:template>

</xsl:stylesheet>
