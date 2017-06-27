Ox Documentation Tool version 0.5 2003-11-06
(c) Wy'east Communications, Mapleton, Utah, USA.
Mike Fitzgerald (mike@wyeast.net)

The Ox Documentation Tool is an open-source Java commmand-line
tool that displays brief syntax-related documentation for
XSLT 1.0 and XPath 1.0.

Display license:

 java -jar ox.jar -l

Display help:

 java -jar ox.jar -help

Display all terms (without definitions):

 java -jar ox.jar -all

Display defintion of a term (element):

 java -jar ox.jar xsl:key

Returns to standard output:

 xsl:key XSLT top-level element
  Declares a key that can be later used with the key() function.

 Attributes:
  name = QName for the key
  match = pattern that the key matches
  use = expression (from matched pattern)

 Content: none

 Example:
  <xsl:key name="State" match="nation/state" use="name"/>

 See Also: key()

Display defintion of a term (function):

 java -jar ox.jar position()

Returns to standard output:

 position() XPath function
  Returns the context position of the current node.

 Return type: number

 Arguments: none

 Example:
  <xsl:value-of select="position()"/>

Display defintion of a term (phrase, enclosed in double quotes):

 java -jar ox.jar "attribute value template"

Returns to standard output:

 attribute value template
  In XSLT, an expression that is surrounded
  by braces and contained in an attribute
  value. For example, the following literal
  result element has an attribute value that
  contains an attribute value template: <days
  number="{3 + $week}">. days is the element
  name, number is the attribute name,
  and the attribute value template, in
  braces, is evaluated to 3 plus the value of
  the week variable. (See "Variable.")
  Attribute value templates may be found in
  the attribute value of literal result elements
  and in XSLT elements that allow
  them, such as in the name attribute of the
  element or attribute instruction elements.

Display multiple terms at once:

 java -jar ox.jar xsl:text xsl:attribute xsl:template

Or use the -xsl option (for terms prefixed with xsl: only):

 java -jar ox.jar -xsl text attribute template

Use the Windows shell script if you prefer:

 ox xsl:text

Here is the script ox.bat:

@echo off
rem run Ox documentation tool on Windows
rem use replaceable parameters %1 %2 %3 %4 %5 %6 %7 %8 %9
rem if not NT/2000/XP
java -jar ox.jar %*

Use the Unix shell script if you prefer:

 ox.sh xsl:text

Here is the script ox.sh:

#! /bin/sh
# run Ox documentation tool in a shell
java -jar ox.jar $*

