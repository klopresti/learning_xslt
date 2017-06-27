<stylesheet version="1.0" xmlns="http://www.w3.org/1999/XSL/Transform">

<template match="methods">
 <copy>
  <apply-templates select="method/name"/>
 </copy>
</template>

<template match="method/name">
 <element name="method" namespace=""><value-of select="text()"/></element>
</template>

</stylesheet>
