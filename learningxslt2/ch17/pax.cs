/*
 * Pax C# XSLT Processor
 */

using System;
using System.IO;
using System.Text;
using System.Xml;
using System.Xml.XPath;
using System.Xml.Xsl;

public class Pax 
{

    public static void Main(String[] args)
    {

       // Output file flag
       bool file = false;

       // Usage strings 
       string info = "Pax C# XSLT processor";
       string usage = "\nUsage: Pax source stylesheet [result]";

       // Test arguments 
       if (args.Length == 0) {
           Console.WriteLine(info + usage);
           Environment.Exit(1);
       } else if (args.Length == 3) {
           // Third argument = output to file
           file = true;
       } else if (args.Length > 3) {
           Console.WriteLine("Too many arguments; exit.");
           Environment.Exit(1);
       } 

       // Create the XslTransform
       XslTransform xslt = new XslTransform();

       // Load the XML document, create XPathNavigator for transform
       XPathDocument doc = new XPathDocument(args[0]);
       XPathNavigator nav = doc.CreateNavigator();

       // Load a stylesheet
       xslt.Load(args[1]);

       // Create the XmlTextWriter       
       XmlTextWriter writer;
       if (file) {
           // Output to file with ASCII encoding  
           writer = new XmlTextWriter(args[2], Encoding.ASCII);
       } else {
           // Output to console  
           writer = new XmlTextWriter(Console.Out);
       }

       // Write XML declaration
       writer.WriteStartDocument();

       // Set indentation to 1
       writer.Formatting = Formatting.Indented;
       writer.Indentation = 1;

       // Transform file
       xslt.Transform(nav, null, writer);

       // Close XmlTextWriter
       writer.Close();

  }

}
